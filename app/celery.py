import os
from decouple import config
from celery import Celery
from celery.schedules import crontab
from celery import shared_task

# set the default Django settings module for the 'celery' program.
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "app.settings")

app = Celery('app')

app.config_from_object('django.conf:settings', namespace='CELERY')

# Load task modules from all registered Django apps.
app.autodiscover_tasks()

# Enable Celery events for monitoring
app.control.enable_events()

# Configure Celery
app.conf.update(
    broker_url=config('REDIS_URL'),
    result_backend=config('REDIS_URL'),
    task_serializer='json',
    accept_content=['json'],
    result_serializer='json',
    timezone='America/Cuiaba',
    enable_utc=True,
    task_track_started=True,
    # Limites de tempo para evitar tarefas presas
    task_time_limit=30 * 60,  # 30 minutes
    task_soft_time_limit=25 * 60,  # 25 minutes
    # Agendamento de tarefas periódicas
    beat_schedule={
        'cleanup-media-files-daily': {
            'task': 'app.celery.cleanup_media_files',
            'schedule': crontab(hour=3, minute=0),  # Daily at 3 AM
        },
    },
)

@shared_task(bind=True)
def cleanup_media_files(self):
    """
    Task para limpar arquivos de mídia temporários.
    """
    from django.conf import settings
    import shutil
    import logging

    logger = logging.getLogger(__name__)
    temp_media_path = os.path.join(settings.MEDIA_ROOT, 'tmp')

    try:
        if os.path.exists(temp_media_path):
            shutil.rmtree(temp_media_path)
            os.makedirs(temp_media_path)
            logger.info("Arquivos de mídia temporários limpos com sucesso.")
        else:
            logger.info("Nenhum arquivo temporário encontrado para limpeza.")
    except Exception as e:
        logger.error(f"Erro ao limpar arquivos de mídia temporários: {e}")
        raise self.retry(exc=e, countdown=60, max_retries=3)
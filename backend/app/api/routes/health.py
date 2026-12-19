from fastapi import APIRouter

router = APIRouter(tags=["health"])


@router.get("/health", summary="Vérifier la disponibilité de l’API")
def health_check() -> dict[str, str]:
    return {"status": "ok", "service": "smart-hotel-maintenance-api"}

from fastapi import FastAPI, Depends, Request, Form
from fastapi.responses import HTMLResponse, RedirectResponse
from fastapi.templating import Jinja2Templates
from fastapi.staticfiles import StaticFiles
from sqlalchemy.orm import Session
from datetime import datetime

import models
from database import engine, get_db

# Create tables if they don't exist
models.Base.metadata.create_all(bind=engine)

app = FastAPI(title="Asset Inventory System")

# Setup Jinja2 Templates
templates = Jinja2Templates(directory="templates")

@app.get("/", response_class=HTMLResponse)
async def home(request: Request, db: Session = Depends(get_db)):
    """Render the main page with a list of assets."""
    assets = db.query(models.Asset).order_by(models.Asset.id.asc()).all()
    return templates.TemplateResponse("index.html", {"request": request, "assets": assets})

@app.post("/add")
async def add_asset(
    employee_name: str = Form(...),
    employee_designation: str = Form(...),
    asset_type: str = Form(...),
    asset_serial_no: str = Form(...),
    date_of_handover: str = Form(...),
    db: Session = Depends(get_db)
):
    """Handle adding a new asset from the form."""
    handover_date = datetime.strptime(date_of_handover, "%Y-%m-%d").date()
    
    new_asset = models.Asset(
        employee_name=employee_name,
        employee_designation=employee_designation,
        asset_type=asset_type,
        asset_serial_no=asset_serial_no,
        date_of_handover=handover_date
    )
    db.add(new_asset)
    db.commit()
    
    # Refresh to safely redirect after creation
    return RedirectResponse(url="/", status_code=303)

from sqlalchemy import Column, Integer, String, Date
from database import Base

class Asset(Base):
    __tablename__ = "assets"

    id = Column(Integer, primary_key=True, index=True) # SL No.
    employee_name = Column(String, index=True, nullable=False)
    employee_designation = Column(String, nullable=False)
    asset_type = Column(String, index=True, nullable=False)
    asset_serial_no = Column(String, unique=True, index=True, nullable=False)
    date_of_handover = Column(Date, nullable=False)

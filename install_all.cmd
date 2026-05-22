@echo off
SETLOCAL ENABLEDELAYEDEXPANSION

REM Liste de tous les packages (séparés par espace)
SET PACKAGES=django flask fastapi bottle tornado hug falcon starlette cherrypy requests httpx aiohttp urllib3 selenium scrapy beautifulsoup4 lxml mechanicalsoup numpy scipy pandas polars dask modin pyarrow h5py tables sympy numba cupy matplotlib seaborn plotly bokeh altair plotnine holoviews hvplot dash dash-bootstrap-components torch torchvision torchaudio torchtext pytorch-lightning tensorflow keras fastai transformers sentence-transformers scikit-learn xgboost lightgbm catboost mlflow pycaret optuna ray jupyterlab notebook ipywidgets voila nbconvert pytest hypothesis tox coverage ruff black flake8 isort pre-commit mypy pydantic opencv-python opencv-contrib-python pillow scikit-image tifffile imageio moviepy pyqt6 kivy wxpython dearpygui pyyaml toml jsonschema marshmallow cerberus sqlalchemy alembic peewee ponydb pymongo redis cassandra-driver psycopg2 mysqlclient networkx igraph graph-tool nltk spacy gensim textblob pattern polyglot flair pyaudio librosa soundfile pygame pydub opencv-python-headless plotly-express cufflinks fabric invoke paramiko cookiecutter jinja2 mako notion-py atlassian-python-api slack-sdk discord.py telethon awscli boto3 google-api-python-client google-cloud-storage pika kafka-python confluent-kafka pyinstaller cx_Freeze nuitka pytz dateutil arrow pendulum faker lorem python-docx openpyxl xlrd xlwt xlsxwriter pdfminer.six PyPDF2 reportlab tkinter geopy folium basemap geopandas cartopy shapely rasterio fiona pyproj rtree rtree tqdm loguru structlog rich click typer fire fastcore poetry pip-tools prefetch protobuf grpcio opencv-python-headless pyopengl moderngl pyglet moviepy pyvulkan pyyaml ruamel.yaml cerberus marshmallow schematics

REM Boucle sur chaque package
FOR %%P IN (%PACKAGES%) DO (
    echo Installing %%P ...
    uv add %%P
    IF ERRORLEVEL 1 (
        echo Failed to install %%P, continuing...
    )
)

echo.
echo All packages processed.
pause
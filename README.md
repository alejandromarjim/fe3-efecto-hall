# Efecto Hall

*[English below](#english)*

Análisis de la práctica: constante de Hall a partir de $U_H$ frente a $B$ (y su comprobación con $U_H$ frente a $I$), tipo y densidad de portadores, movilidad, y anchura de la banda prohibida a partir de $\ln\sigma$ frente a $1/T$. Se puede trabajar en **MATLAB** o en **Python**.

**Carpetas:** elija la de MATLAB o la de Python; las dos hacen lo mismo.
- `matlab/`: los programas de MATLAB (en `matlab/en/`, con los comentarios en inglés).
- `python/`: los mismos programas en Python, como archivos `.py` y como cuadernos de Jupyter `.ipynb` (en `python/en/`, con los comentarios en inglés), y `requirements.txt` con las librerías.
- `datos/`: datos de ejemplo **simulados** para probar el código antes de la práctica.

**Datos de ejemplo** (`datos/`):

- `hall_B_ejemplo.csv`: $B$ (mT) y $U_H$ (mV) a $I = 2$ mA.
- `hall_I_ejemplo.csv`: $I$ (mA) y $U_H$ (mV) a $B = 250$ mT.
- `conductividad_T_ejemplo.csv`: $T$ (°C) y $U_\text{muestra}$ (V) a $I = 2$ mA y $B = 0$.

Los datos de ejemplo son de **otro sistema** distinto del de la práctica (una muestra de silicio tipo n calentada hasta 400 °C, en lugar del germanio), así que sirven para aprender a usar el código, no para el informe.

**Con sus datos:** guárdelos como CSV con una fila de cabecera y el mismo orden de columnas que los de ejemplo, con los nombres de la tabla, en la misma carpeta que el programa que vaya a usar (`matlab/` o `python/`). Si el programa no los encuentra, usa los de ejemplo y lo dice al empezar.

**Descargar:** botón verde «Code» → «Download ZIP» y descomprima la carpeta.

## Opción 1: MATLAB (carpeta `matlab/`)

| Archivo | Para qué |
|---|---|
| `matlab/analisis_hall.m` | $R_H$, signo y densidad de portadores, $\sigma_0$ y $\mu_H$, y $E_g$ con un ajuste en la región intrínseca. Sus datos: `hall_B.csv`, `hall_I.csv` y `conductividad_T.csv`; ponga al principio las dimensiones de su muestra, las corrientes, el campo y la temperatura a partir de la cual la muestra es intrínseca (`T_intr`). |

**Necesita:** MATLAB R2019a o posterior (usa `readmatrix`), sin toolboxes. Ejecute los programas desde la carpeta `matlab/` (o `matlab/en/`).

## Opción 2: Python (carpeta `python/`, sin MATLAB)

| Archivo | Para qué |
|---|---|
| `python/analisis_hall.py` y `.ipynb` | El mismo análisis. |
| `python/en/` | Las mismas versiones con los comentarios en inglés. |

**Librerías** (`python/requirements.txt`): numpy, scipy, matplotlib y jupyter.

**Instalación (una vez):**
1. Instale Python 3.9 o posterior. Lo más sencillo es [Anaconda](https://www.anaconda.com/download), que ya trae casi todo; también vale Python de [python.org](https://www.python.org/downloads/).
2. Abra una terminal (en Windows, *Anaconda Prompt*), entre en la carpeta `python/` del repositorio e instale las librerías:
   ```
   pip install -r requirements.txt
   ```

**Uso:** los archivos `.py` se ejecutan con `python archivo.py` desde la carpeta `python/`. Los cuadernos `.ipynb` se abren con Jupyter (`jupyter notebook` o `jupyter lab` en la carpeta `python/`), con VS Code o subiéndolos a Google Colab; se ejecutan celda a celda (Mayús + Intro).

---

Física Experimental III · Grado en Física · Universidad de Castilla-La Mancha (Toledo). El guion completo de la práctica está en el Campus Virtual.

<a id="english"></a>
# English: Hall Effect

Analysis of the experiment: Hall constant from $U_H$ against $B$ (checked with $U_H$ against $I$), carrier type and density, mobility, and band gap from $\ln\sigma$ against $1/T$. You can work in **MATLAB** or in **Python**.

**Folders:** choose the MATLAB one or the Python one; both do the same.
- `matlab/`: the MATLAB programs (in `matlab/en/`, with comments in English).
- `python/`: the same programs in Python, as `.py` files and as Jupyter notebooks `.ipynb` (in `python/en/`, with comments in English), and `requirements.txt` with the libraries.
- `datos/`: **simulated** sample data to try the code before the lab session.

**Sample data** (`datos/`):

- `hall_B_ejemplo.csv`: $B$ (mT) and $U_H$ (mV) at $I = 2$ mA.
- `hall_I_ejemplo.csv`: $I$ (mA) and $U_H$ (mV) at $B = 250$ mT.
- `conductividad_T_ejemplo.csv`: $T$ (°C) and $U_\text{sample}$ (V) at $I = 2$ mA and $B = 0$.

The sample data come from **a different system** from the one in the lab session (an n-type silicon sample heated up to 400 °C, instead of germanium), so they are for learning to use the code, not for the report.

**With your data:** save them as CSV files with one header row and the same column order as the sample ones, with the names in the table, in the same folder as the program you are going to use (`matlab/` or `python/`). If the program does not find them, it uses the sample data and says so at the start.

**Download:** green “Code” button → “Download ZIP” and unzip the folder.

## Option 1: MATLAB (`matlab/` folder)

| File | Purpose |
|---|---|
| `matlab/en/hall_analysis.m` | $R_H$, carrier sign and density, $\sigma_0$ and $\mu_H$, and $E_g$ with a fit in the intrinsic region. Your data: `hall_B.csv`, `hall_I.csv` and `conductividad_T.csv`; set at the top the dimensions of your sample, the currents, the field and the temperature above which the sample is intrinsic (`T_intr`). |

**Requires:** MATLAB R2019a or later (it uses `readmatrix`), no toolboxes. Run the programs from the `matlab/` folder (or `matlab/en/`).

## Option 2: Python (`python/` folder, without MATLAB)

| File | Purpose |
|---|---|
| `python/en/hall_analysis.py` and `.ipynb` | The same analysis. |
| `python/` | Spanish versions. |

**Libraries** (`python/requirements.txt`): numpy, scipy, matplotlib and jupyter.

**Installation (once):**
1. Install Python 3.9 or later. The easiest option is [Anaconda](https://www.anaconda.com/download), which already includes almost everything; Python from [python.org](https://www.python.org/downloads/) also works.
2. Open a terminal (on Windows, *Anaconda Prompt*), go into the `python/` folder of the repository and install the libraries:
   ```
   pip install -r requirements.txt
   ```

**Usage:** the `.py` files run with `python file.py` from the `python/` folder. The `.ipynb` notebooks open with Jupyter (`jupyter notebook` or `jupyter lab` in the `python/` folder), with VS Code or by uploading them to Google Colab; run them cell by cell (Shift + Enter).

---

Experimental Physics III · BSc in Physics · University of Castilla-La Mancha (Toledo). The full lab script is on the Virtual Campus.

# Hall effect: Hall constant, carriers, mobility and band gap
# Experimental Physics III - UCLM. Python version of hall_analysis.m
# Requires: numpy, scipy, matplotlib
import os
import numpy as np
import matplotlib.pyplot as plt
from scipy.stats import linregress

CARPETAS = ['.', '..', os.path.join('..', 'datos'),
            os.path.join('..', '..'), os.path.join('..', '..', 'datos')]


def buscar(*nombres):
    """First file that exists: your data and, if they are not there, the sample data"""
    for nombre in nombres:
        for carpeta in CARPETAS:
            ruta = os.path.join(carpeta, nombre)
            if os.path.exists(ruta):
                return ruta
    raise FileNotFoundError(nombres[0])


# --- Sample and measurement data (replace them with yours)
d = 0.5e-3       # sample thickness (m)
Lm = 20e-3       # length between voltage contacts (m)
w = 10e-3        # sample width (m)
I_fija = 2e-3    # current in the U_H against B measurement (A)
B_fijo = 0.25    # field in the U_H against I measurement (T)
I_T = 2e-3       # current in the temperature measurement (A)
T_intr = 330     # temperature (C) above which the sample is intrinsic
q = 1.602176634e-19   # C
kB = 1.380649e-23     # J/K

# --- 1. U_H against B: Hall constant
f1 = buscar('hall_B.csv', 'hall_B_ejemplo.csv')
print('Data:', f1)
B_mT, UH_mV = np.loadtxt(f1, delimiter=',', skiprows=1, unpack=True)
aj = linregress(B_mT * 1e-3, UH_mV * 1e-3)
RH, dRH = aj.slope * d / I_fija, aj.stderr * d / I_fija     # U_H = R_H*I*B/d
print(f'R_H = ({RH:.3e} +/- {dRH:.1e}) m^3/C')
if RH < 0:
    print('R_H < 0: the majority carriers are electrons (n type)')
else:
    print('R_H > 0: the majority carriers are holes (p type)')
n_port = 1 / (abs(RH) * q)
print(f'Carrier density: n = {n_port:.2e} m^-3')
plt.figure()
plt.plot(B_mT, UH_mV, 'o', label='data')
plt.plot(B_mT, (aj.slope * B_mT * 1e-3 + aj.intercept) * 1e3, '-', label='fit')
plt.xlabel('B (mT)'); plt.ylabel('U_H (mV)'); plt.grid(); plt.legend()
plt.title('Hall voltage against field')
plt.show()

# --- 2. U_H against I (check)
f2 = buscar('hall_I.csv', 'hall_I_ejemplo.csv')
I_mA, UH2_mV = np.loadtxt(f2, delimiter=',', skiprows=1, unpack=True)
aj2 = linregress(I_mA * 1e-3, UH2_mV * 1e-3)
print(f'From U_H against I: R_H = ({aj2.slope*d/B_fijo:.3e} +/- {aj2.stderr*d/B_fijo:.1e}) m^3/C')
plt.figure()
plt.plot(I_mA, UH2_mV, 'o', I_mA, (aj2.slope * I_mA * 1e-3 + aj2.intercept) * 1e3, '-')
plt.xlabel('I (mA)'); plt.ylabel('U_H (mV)'); plt.grid()
plt.show()

# --- 3. Conductivity and mobility at room temperature
f3 = buscar('conductividad_T.csv', 'conductividad_T_ejemplo.csv')
Tc, Um = np.loadtxt(f3, delimiter=',', skiprows=1, unpack=True)
sigma = I_T * Lm / (Um * w * d)      # S/m
sigma0 = sigma[0]                     # first point, at room temperature
mu = abs(RH) * sigma0
print(f'sigma_0 = {sigma0:.2f} S/m,  mu_H = {mu:.4f} m^2/(V s)')

# --- 4. Band gap: ln(sigma) against 1/T
TK = Tc + 273.15
x, y = 1 / TK, np.log(sigma)
sel = Tc >= T_intr                    # intrinsic region only
aj3 = linregress(x[sel], y[sel])
Eg, dEg = -2 * kB * aj3.slope / q, 2 * kB * aj3.stderr / q    # ln(sigma) = -Eg/(2 kB T) + cte
print(f'E_g = ({Eg:.3f} +/- {dEg:.3f}) eV')
plt.figure()
plt.plot(x * 1e3, y, 'o', label='data')
plt.plot(x[sel] * 1e3, aj3.slope * x[sel] + aj3.intercept, '-', lw=2, label='fit (intrinsic region)')
plt.xlabel('1/T (10$^{-3}$ K$^{-1}$)'); plt.ylabel(r'ln($\sigma$ / (S/m))'); plt.grid(); plt.legend()
plt.show()

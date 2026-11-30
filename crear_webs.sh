#!/bin/bash
# Genera las webs del servidor Alpha. Uso: sudo bash crear_webs.sh
BASE=${1:-/srv/webs}
mkdir -p $BASE/zqalpha/privado $BASE/redcomun $BASE/zqalphapruebas

cat > $BASE/estilo.css <<'EOF'
body{margin:0;font-family:system-ui,sans-serif;background:#111827;color:#e5e7eb}
header{padding:60px 20px;text-align:center;background:linear-gradient(135deg,var(--c),#111827)}
h1{margin:0;font-size:2.6rem}
main{max-width:900px;margin:30px auto;padding:0 20px;display:grid;gap:18px;grid-template-columns:repeat(auto-fit,minmax(240px,1fr))}
article{background:#1f2937;padding:20px;border-radius:12px;border-top:4px solid var(--c)}
h2{margin-top:0;font-size:1.2rem}
a{color:#fbbf24}
footer{text-align:center;padding:20px;color:#9ca3af}
EOF

card() { echo "<article><h2>$1</h2><p>$2</p></article>"; }

# pagina  archivo  color  titulo  subtitulo  contenido
pagina() {
cat > "$BASE/$1" <<EOF
<!DOCTYPE html>
<html lang="es">
<head><meta charset="utf-8"><meta name="viewport" content="width=device-width">
<title>$3</title><link rel="stylesheet" href="/estilo.css"></head>
<body style="--c:$2">
<header><h1>$3</h1><p>$4</p></header>
<main>$5</main>
<footer>Servidor Alpha · Zona de Cuarentena Alpha</footer>
</body></html>
EOF
}

pagina zqalpha/index.html "#166534" "Zona de Cuarentena Alpha" "Información para los habitantes" "
$(card "Raciones" "Reparto lunes y viernes de 9:00 a 13:00 en el almacén central. Lleva tu cartilla.")
$(card "Toque de queda" "De 22:00 a 6:00 no se puede circular sin autorización.")
$(card "Enfermería" "Abierta las 24 horas. Avisa si ves mordeduras, fiebre o esporas.")
$(card "Zona privada" "Solo personal autorizado. <a href='/privado/'>Entrar</a>")"

pagina zqalpha/privado/index.html "#7f1d1d" "Área restringida" "Has superado la autenticación" "
$(card "Patrullas" "Turno norte a las 6:00, turno sur a las 14:00.")
$(card "Suministros" "Medicinas para 12 días y combustible para 8.")"

pagina redcomun/index.html "#1e40af" "Red Común" "Datos compartidos entre zonas de cuarentena" "
$(card "Estado de las zonas" "Alpha: estable. Beta: pendiente de suministros.")
$(card "Intercambios" "Alpha ofrece alimentos y solicita antibióticos.")
$(card "Rutas seguras" "Carretera este abierta solo de día y con escolta.")"

pagina zqalphapruebas/index.html "#92400e" "Entorno de pruebas" "Panel del administrador de sistemas" "
$(card "Servidor" "Ubuntu Server con Apache 2.4.")
$(card "Pendiente" "Revisar logs, caducidad del certificado y copias de seguridad.")
$(card "Aviso" "Aquí se prueban los cambios antes de publicarlos.")"

for s in zqalpha redcomun zqalphapruebas; do
  cp $BASE/estilo.css $BASE/$s/
  pagina $s/404.html "#7f1d1d" "Error 404" "Esta zona no existe o ha sido evacuada" "$(card "¿Te has perdido?" "<a href='/'>Volver al refugio (inicio)</a>")"
done
rm $BASE/estilo.css
echo "Webs creadas en $BASE"

# Une estado_cita.json: .[0] = el que ya está en GitHub, .[1] = el de esta revisión.
# Gana lo de esta revisión, pero no se pierde ninguna marca de aviso ni la cita agendada.
.[1] + {
  booked: ((.[0].booked // false) or (.[1].booked // false)),
  notified_other_hashes: (((.[0].notified_other_hashes // []) + (.[1].notified_other_hashes // [])) | unique),
  ultimo_resumen: ([.[0].ultimo_resumen, .[1].ultimo_resumen] | map(select(. != null)) | max)
}

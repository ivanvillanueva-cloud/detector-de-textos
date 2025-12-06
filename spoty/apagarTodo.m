function apagarTodo(a, ledAmor, ledTristeza, ledAlegria)
% APAGARTODO  Apaga los LEDs del sistema de reconocimiento

    writeDigitalPin(a, ledAmor,       0);
    writeDigitalPin(a, ledTristeza,   0);
    writeDigitalPin(a, ledAlegria,    0);

end

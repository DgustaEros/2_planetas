
//função de screenshake
function screenshake(_treme = 0)
{
    //checando se a instancia do objeto screenshake existe
    if instance_exists(obj_screenshake)
    {
        //checando se o valor do treme atual e maior que o treme 
        //acessando obj_screenshke
        with(obj_screenshake)
        {
            //se _treme for maior q treme
            if(_treme > treme)
            {
                //treme = _treme
                treme = _treme
            }
        }
    }
}

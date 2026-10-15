import 'package:matus_flutter/Api/productsData.dart';
import 'package:matus_flutter/common/ServiceHandler.dart';
import 'package:matus_flutter/dto/SingleProductResponse.dart';

class Getproductservice extends Servicehandler<int, Singleproductresponse> async {
  
  @override
  Future<Singleproductresponse> execute(int id) {

    if (id<1) {
      throw Exception("El id del producto debe ser mayor a 0");
    }

    if(id == ""){
      throw Exception("El id del prducto no puede ser nulo");
    }
    return await fetchLogin(id);
  }
}
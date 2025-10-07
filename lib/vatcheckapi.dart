library vatcheckapi;
import 'dart:convert'; import 'package:http/http.dart' as http;
class VatcheckapiClient{ final String apiKey; final Uri baseUri; VatcheckapiClient(this.apiKey,{Uri? baseUri}): baseUri=baseUri??Uri.parse('https://api.vatcheckapi.com');
  Future<Map<String,dynamic>> status() async{ final r=await http.get(baseUri.replace(path: baseUri.path+'status'), headers:{'apikey':apiKey}); _ok(r); return jsonDecode(r.body) as Map<String,dynamic>; }
  Future<Map<String,dynamic>> validate(String vat) async{ final uri=baseUri.replace(path: baseUri.path+'validate', queryParameters:{'vat_number':vat}); final r=await http.get(uri, headers:{'apikey':apiKey}); _ok(r); return jsonDecode(r.body) as Map<String,dynamic>; }
  void _ok(http.Response r){ if(r.statusCode<200||r.statusCode>=300){ throw Exception('vatcheckapi error: ${r.statusCode} ${r.body}'); } }
}

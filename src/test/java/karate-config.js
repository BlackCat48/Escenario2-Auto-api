function fn() {

  var env = karate.env; // get system property 'karate.env'
  //karate.configure('ssl',true)
  karate.log('karate.env system property was:', env);
  var config = {
        baseUrl:'',
        env: env,
        myVarName: 'someValue',
        idPet:0
  };

  if (!env) {
    env = 'dev';
  }

  if (env == 'dev') {
    config.baseUrl = 'https://petstore.swagger.io/v2e/'
    // customize
    // e.g. config.foo = 'bar';
  } else if (env == 'test') {
    config.baseUrl = 'https://petstore.swagger.io/v2/'
    // customize
  }
  return config;
}
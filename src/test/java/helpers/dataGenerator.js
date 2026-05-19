function fn() {

    var timestamp = java.lang.System.currentTimeMillis();

    return {

        createUser: function () {

            return {

                nome: 'Milosch Marko',
                email: 'milosch' + timestamp + '@test.com',
                password: '123456',
                administrador: 'true'
            };
        }
    };
}
$(document).ready(function() {
  $("tr #btDelete").click(function (e) {
    e.preventDefault();
    var idp = $(this).parent().find('#idpp').val();
    swal({
                title: "Estas seguro?",
                text: "Una vez borrado no se recuperara",
                icon: "warning",
                buttons: true,
                dangerMode: true,
              })
              .then((willDelete) => {
                if (willDelete) {
                    eliminarPlato(idp);
                  swal("Tu plato ha sido eliminado", {
                    icon: "success",
                  }).then((willDelete)=>{
                  parent.location.href="controlador?accion=Carrito";
              });
                } else {
                  swal("Eliminacion cancelada");
                }
              });
                });
  function eliminarPlato(idp){
      var url="controlador?accion=Delete&idp="+idp;
      console.log("eliminado");
      $.ajax({
          type:'POST',
          url:url,
          async: true,
          success: function (data,textStatus, jqXHR){
              
          }
      } );
  }
});


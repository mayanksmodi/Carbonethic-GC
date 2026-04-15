import UIKit

class PlotListViewController: UIViewController {
    
    @IBOutlet weak var searchBar_PlotList: UISearchBar!
    @IBOutlet weak var tableView_PlotList: UITableView!
    @IBOutlet weak var btn_UploadAll: UIButton!
    
    private var plotControllerModelResponse :PlotControllModelResponse?
    private var plotController:PlotController?
    var plotResponseData = [PlotResponseData]()
    var arrFilterplotResponseData = [PlotResponseData]()
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        plotController = PlotController()
    }
    
    //MARK: - ViewController LifeCycle Method.
    override func viewDidLoad() {
        super.viewDidLoad()
        plotController?.delegate = self
        do{
            try plotController?.getPlots()
        }catch{
          return
        }
        searchBar_PlotList.delegate = self
        tableView_PlotList.delegate = self
        tableView_PlotList.dataSource = self
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    //MARK: - Upload All Button Action Method.
    @IBAction func btnUploadAllAction(_ sender: Any) {
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
   
    func getPlotControllerModelResponse()throws->PlotControllModelResponse {
        do{
            if plotControllerModelResponse != nil {
                return self.plotControllerModelResponse!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
        
    }
    func setPlotControllerModelResponse(plotControllerModelResponse:PlotControllModelResponse?)throws{
        do{
            if plotControllerModelResponse != nil {
                self.plotControllerModelResponse = plotControllerModelResponse
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
}


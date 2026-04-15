

import UIKit

class InboxViewController: UIViewController {
    
    @IBOutlet weak var searchBar_PlotList: UISearchBar!
    @IBOutlet weak var tableView_PlotList: UITableView!
    @IBOutlet weak var lbl_NoRecordFound: UILabel!
    private var plotControllerModelResponse :PlotControllModelResponse?
    private var plotController:PlotController?
    var plotResponseData:[PlotResponseData]?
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
        tableView_PlotList.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: true)
    }
    
    //MARK: - Back Button Action Method.
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
   
    func setPlotControllModelResponse(plotResponseData: [PlotResponseData]?)throws{
        
        do{
            if plotResponseData != nil {
                self.plotResponseData = plotResponseData!
            }else{
                throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
            }
        }catch{
            throw ResultType.error(ServiceMessage.getInvalidSetResponseModelMessage()!)
        }
    }
    
    func getPlotControllModelResponse()throws -> [PlotResponseData]?{
        do{
            if self.plotResponseData != nil {
                return self.plotResponseData
            }else{
                throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
            }
        }catch {
            throw ResultType.error(ServiceMessage.getInvalidGetResponseModelMessage()!)
        }
        
    }
}


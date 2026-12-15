Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348124;
	b=odei0hNzkt2JjeSD7rSGE8REY2Tt9L9+Xu/Cssor+pphsdFEiLSQdN2+E+LPhV/EJl5m
	 9eN+JimYlOH3GYdFONwIUXyjsGMKQy15opgIR4aF0tupvG1G94UMZF2HI8PEkCi9ZzUYY
	 SmtoDDyEXGc3EEvynEF1+fZPg73v2QGJABVVYSu8ftqJD65foNce5+pDKYjzLx4Bost+D
	 d+niVjsrTON56TrBKzsgum7Df6brU+AQ6qZ2BqCrXGFWxq/OAMNgzC2U76IJDI0XpZNLM
	 tMQyJt+D5+KH98RhTEXEfzeyJLx4mDLXLjnzQtaTtQaWsHHySfOzlxcJDCCuvZPv2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NxmEedGu5aYWdFCqqLMNRbTTbgk21TOPtcJ0R/aKjVc=;
	b=Y2i79BsSGA01g4ticZVaHWbKwSwRpviUKgKlERduL+p/GflC+IfU7V9gE4T7RaR9X0/o
	 NWy6JcEV0t51jECvsbu15D3BIwKURorOC4IBGsG5b6nNe5uswbgBO2FENhCJ1PBbiDVmd
	 igDw26OXw/bQVpcrImpfpIxbQA+ZY5XXlX6XB8qf5my342KsooyscLQY/IahP5hs9+HeV
	 pkjL7aD5vKg2s1T2Tv0gz8oNFep8+vEjkoglhZ+ae5JnRnogi6U1jADmR11ZqByfeYD3c
	 087QFUX68pENtYpc2/MKI4phDNc6xGJSdasRR9ozvBARu31LYF35W84OGRpr2GGXYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RD3ubhdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aByRSuep;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93B5606A336
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93B5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RD3ubhdZ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aByRSuep
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27vC2573159
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:22:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NxmEedGu5aYWdFCqqLMNRbTTbgk21TOPtcJ0R/aKjVc=; b=RD3ubhdZrlUiO5J9
	nGFbwzWApstktcVNaGZcuFreAZslugWM43JVEHfACClFvZ3c57zIGZ6etQdpU3P3
	NpJpYCX21bP/tmK/n25pOK2xZQqHgcF+M7xA0dvnltlVbo6/tUmi65G2ma71sPLX
	oxYm8QhP+bMd6dvIn7kOQgvA5h/ahMlImlrrRgMU9/AhmF9PU1RmAw4MOvnheaTp
	7Y1DJYrK+WtZp7iiL3jKoHUrX/p4pXWBvsQQdOdD7/Na2Fk7h/Pr9phHrkdzYPnS
	1sESBwJ4eXu4nWJ2HzyNKR7dcDRlQzBVS/Zrmx2K0L3YdSjUT2/bLnT+VAkW5Crz
	P0P00g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42mbw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:22:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so611164b3a.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348122; x=1797952922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxmEedGu5aYWdFCqqLMNRbTTbgk21TOPtcJ0R/aKjVc=;
        b=aByRSuep05OEWCyOlNBYq4tQF3DI7nvWB98rtPFQyvX+VFA3AFUfnrMvgAQcPCh++N
         VVrSGLKUjeCQDvZWCuKlQVuBxzH3nxQ8/OOIlK2He9swiyKMOCH1eM1EqyHP+4aAZKCE
         kczwvmR8XVpQFtMemwldZ8MYwTz7N71oFVcWv20EfLI3juygKIN/+lo3lMgB+48BuH4j
         0k4Z/jE0wt2tGLtm1HzMQBGxvMHXuXhvmkAyoFKjVLzV9NYz8XcWAhW1afUuoO9ZytZ4
         MWBTtIG4B8LUQZDs9uJ0KvqSi6kJAhOkJcP0KZF+909F5J6OycWiXKq7H4a6Aq2DInfn
         iLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348122; x=1797952922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NxmEedGu5aYWdFCqqLMNRbTTbgk21TOPtcJ0R/aKjVc=;
        b=NAxQ/ZGTgIirssH78PdptzCHTyLAl8QaXxyREHKHxodkpFcSp2jzxL8zKCqIzfVZDE
         2bBTb3iYg2NY3WxIyBvkRsjz7VcNm3FqszUotQOEAr7fbcXABaflGZmex2QFKrUvzQhe
         XxJZCLO/jCyGUB5iQxrQ4+b9R9ZMIdrTnTd+B73EVERMYAXcOv4XwcwWEChlL7WlyGo8
         iEV5LLgy0B7VwbbQRgKcHwytEzHFu93i9WBmUqjv+9EsyK3BfUvfelQjxyj+wbaut9jn
         869lyAi+vnzbzpQ/MCSdIxiVzarhjjlKLwi5Ps0S/GDmZBJfY4ds/vBYMWCWABzd7pf7
         j7Hw==
X-Forwarded-Encrypted: i=1; AL+hErHmoLSFuTZq+SmiM8uvehEQb0CYGR6LcRaG2j/m/uwMi1ta1LA1hIcs8NZyXs/gdVSR079Q/Sho5po=@vger.kernel.org
X-Gm-Message-State: AB4q+uFClVrGZuAG+nAxhdIux4giG2qv4HpNqST2lb3qrsvhVcKXqUVf
	HBgWYlcX90sfvQcK31ciC60PWA64MB4ontIPxQIdojcO6G9EEFTUn0xZohIYr12Dhzjo0KPAABn
	zf5i+LJM1NPggPO9GI27Wr25Qu9kDrhOtifAUr3ZNeRFtMfu3i27yZQH47G76VKs=
X-Gm-Gg: AZFdTZdyzxOX58+SDpOH+++mIG2W7rfwJP4nimIO/lmo0eU3n9CAhj2gN30HNUG6m54
	C6UBDiWeOeTnXqmeDOhaQpraLn8AAkcjaM+wqlH4lpcGJ832Gy6EhA34MV4rWfxhVlUuiyO+UXp
	U6jMUSi5vnsBo08EPhkODBxtbdCH5cSvTWvLNRzsZ/ixhdyXDv0wgH8dVOIe7/pPfSe8gKvydub
	c9cVyATzmwJQTvelxiF/zIDvquolw7qVWawXw/QVU2fqiDB3iC3j3DdITASZMW7jOEUw0xnWXa+
	drnLS/SEBLnoabuDn2pfesB5SMBCOdl6M/kLOaoUfAJXtpiQu8oniyEUkcErXrEgaj0BE9cgpbx
	g3ouTlnYtkbrl9h91Bo9EU6uesWMSD0MmKbET5FsBPJd9/iksZ97RLzVyDhA1x8CNAiSh1/5JnN
	D8Elmrr3RqhRQsVmpafietDJok12jxJib+gGpaTA==
X-Received: by 2002:a05:6a00:1796:b0:893:32df:ebe6 with SMTP id d2e1a72fcca58-8ef4f027cc1mr1963206b3a.23.1797348122262;
        Tue, 15 Dec 2026 07:22:02 -0800 (PST)
X-Received: by 2002:a05:6a00:1796:b0:893:32df:ebe6 with SMTP id d2e1a72fcca58-8ef4f027cc1mr1963178b3a.23.1797348121749;
        Tue, 15 Dec 2026 07:22:01 -0800 (PST)
Received: from [10.218.48.51] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm2503613b3a.20.2026.12.15.07.21.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:22:01 -0800 (PST)
Message-ID: <ef3ab73c-40e6-4c3c-b8db-e95f20f25fda@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:57 +0530
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] usb: dwc3: core: add dwc3_phy_set_mode() helper
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Marek Vasut <marex@nabladev.com>, linux-usb@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
 <20261215-dwc3-phy-set-mode-ext-v2-v5-2-fbaf1679a0a3@foss.st.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261215-dwc3-phy-set-mode-ext-v2-v5-2-fbaf1679a0a3@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215b1b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=8b9GpE9nAAAA:8 a=EUspDBNiAAAA:8 a=9DZBGDGtAWPVa8GAFukA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=T3LWEMljR5ZiDmsYVIUa:22
X-Proofpoint-ORIG-GUID: YjDlarlceGddRjMUJ35FEIW3yx6w3pIK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX/xb3stIFWdZO
 CA0n6avivNOtdAzr4V2ZNejh3clA0q/rcJmE6z3Ji8T8lCwTNQi/JAw1RFlAqeUxErf6CkhMteE
 Q3vLNySKzDZstbMjrs8ibHE7FMXV9FMskBAoKEm5sRz94hW3+51Xoo0gS5duuQ4mgNcO3MTc6rl
 YCy9JoK9KHFEaas90pK0v6FzH7tVfDmi0u1hHAlf+3jsPXL38Ka6qHZq1Z3ub2Zb7muDpT+SWzu
 6z/X5RxX1Aefn1C5zf6jFwaWUJCaMuMZDtBCMv8diyYn7/MjRRu93hH9/HMxPUuH/zsKYugRf3t
 eteV4C0imVc+SeeA5NcqaufM5bo4b3wskHg9yP76Ei81NkpF7kVLc48G8vc2/MpjgAgrnR6LwNR
 kCsVSJRys9RTVmu2O4XnOHscXazyaU9MUTBoetZCHt+1eXupx4/TJsQFb6MPl3ZVTQPupHWm2r0
 uTCNGK/SVKpbtRG+8aA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX7KXNuX0wbCED
 Lp1W/LXOKp3XXStW/Du4Xd0sDRL9xvBFi6DQ8WMHfVbH0sOPmo+krJwN6UFbX0eHV53FUlZrT/o
 eH5TXsgHnTia7kxSliXOnAC7HFtsfO8=
X-Proofpoint-GUID: YjDlarlceGddRjMUJ35FEIW3yx6w3pIK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061



On 12/15/2026 8:28 PM, Fabrice Gasnier wrote:
> The generic PHY mode update sequence for host and device roles is
> open-coded in both __dwc3_set_mode() and dwc3_core_init_mode():
> host mode is set on all USB2/USB3 ports, while device mode is only set
> on the first USB2/USB3 PHY.
> 
> Factor it out into a dwc3_phy_set_mode() helper, so that a later change
> can update all PHYs consistently in a single place.
> 
> No functional change intended.
> 
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Regards,
Krishna,

> ---
>   drivers/usb/dwc3/core.c | 34 ++++++++++++++++++++--------------
>   1 file changed, 20 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 86d6fe5cf906..d2171cc15fdf 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -188,6 +188,22 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
>   }
>   EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
>   
> +static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode)
> +{
> +	int i;
> +
> +	if (mode == PHY_MODE_USB_DEVICE) {
> +		phy_set_mode(dwc->usb2_generic_phy[0], mode);
> +		phy_set_mode(dwc->usb3_generic_phy[0], mode);
> +		return;
> +	}
> +
> +	for (i = 0; i < dwc->num_usb2_ports; i++)
> +		phy_set_mode(dwc->usb2_generic_phy[i], mode);
> +	for (i = 0; i < dwc->num_usb3_ports; i++)
> +		phy_set_mode(dwc->usb3_generic_phy[i], mode);
> +}
> +
>   static void __dwc3_set_mode(struct work_struct *work)
>   {
>   	struct dwc3 *dwc = work_to_dwc(work);
> @@ -197,7 +213,6 @@ static void __dwc3_set_mode(struct work_struct *work)
>   	u32 desired_dr_role;
>   	enum usb_role requested_role;
>   	bool notify_glue;
> -	int i;
>   
>   	mutex_lock(&dwc->mutex);
>   	spin_lock_irqsave(&dwc->lock, flags);
> @@ -282,10 +297,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>   			if (dwc->usb2_phy)
>   				otg_set_vbus(dwc->usb2_phy->otg, true);
>   
> -			for (i = 0; i < dwc->num_usb2_ports; i++)
> -				phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
> -			for (i = 0; i < dwc->num_usb3_ports; i++)
> -				phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
> +			dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
>   
>   			if (dwc->dis_split_quirk) {
>   				reg = dwc3_readl(dwc, DWC3_GUCTL3);
> @@ -301,8 +313,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>   
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, false);
> -		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
> -		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
> +		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
>   
>   		ret = dwc3_gadget_init(dwc);
>   		if (ret)
> @@ -1669,7 +1680,6 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>   {
>   	struct device *dev = dwc->dev;
>   	int ret;
> -	int i;
>   
>   	switch (dwc->dr_mode) {
>   	case USB_DR_MODE_PERIPHERAL:
> @@ -1678,8 +1688,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>   
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, false);
> -		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
> -		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
> +		dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
>   
>   		ret = dwc3_gadget_init(dwc);
>   		if (ret)
> @@ -1691,10 +1700,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>   
>   		if (dwc->usb2_phy)
>   			otg_set_vbus(dwc->usb2_phy->otg, true);
> -		for (i = 0; i < dwc->num_usb2_ports; i++)
> -			phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
> -		for (i = 0; i < dwc->num_usb3_ports; i++)
> -			phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
> +		dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
>   
>   		ret = dwc3_host_init(dwc);
>   		if (ret)
> 


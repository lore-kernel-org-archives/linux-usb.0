Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822524;
	b=mJBE+hNSUEWIpqFw50BkQ2h+TcDYIJlE4OGu8GKTq/GM6XXPQEcngN+pg68XtCemq2mV
	 qPQOldwbUX7AD7y+WeuDBMrOo+YoGEqpWDW3dZujXarxKAiCkPHdfm5TplVwxU3sTBpZO
	 wCym0husBFUKn6HJcNlQ5AdmH5w7MaEpeJthFB3eKf0Cltfq1WGP4rPiHPyYmdSE6RePL
	 lVnNoqYz0qVqelqDZB6Q4SehkylJEA9xEFB3FwgbIH/W+vQ3CDNzMD4eUdMw14Q6XLGMK
	 rB9E3OP65/BnlXdTa3PKBXq3A1uDW6HSvt6v8pqgAUj5r6oAbV2yVyBdeL3zakAtcOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822524;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vFgGuXJE0tpTM+thhrbPLQMOpHcwVPsUbF5LY8uPQ2c=;
	b=5PiAK9uD/vvYVT+whpPNYkib1756U8TVFgbmbYxzqURAhPuSALZvzyRtUN1Zzg2fFRXh
	 6pVcwskapz6GgsXdZvL61imKaYKRKFNOlFRqLcRaR4LVE4W0XmP2BqQTsuY6+3EDeYvmq
	 YHTKtqh9Mb+SFIZfOCGpdyudyKnOZFvfAhhwTxvWU98/aufn9MXaoyCOBXvGlK1h4yTYq
	 0w8MQbEpjwpL2Wumz8kyMy3mLmgCM/Gv0XUgCTnnJnclJREMQYV0Jh6WULiflNLcbooaR
	 vPAg/brnTvZHwv59KHYv+fRBxDJiFxw96XmsbW3/RxU1ZuXLFSaPL7vfucaJZSHPg0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MccJuzw6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.24
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013024.outbound.protection.outlook.com [52.101.72.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1466C606A32D;
	Wed,  9 Dec 2026 13:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1466C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MccJuzw6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T9fBcwRd+ob3h58pN0a8cwqP33q6TO40vDJM1D5yZYXm9qUmLhKgCWSE8HOXGRmBVnZ68jfg2BqIBN3zxbUfWEea+/vP/ul9wPmfOxAkkmoDxz2b4sGZ6oXHd45DBQQHsca2JtrGKLz+0qJbLiHHKDqehG8ajUbl1DF6zu3Tyfzn/kyxj4owkmkFIjTQp/W2rlUtZB1dNjGbokcZfWa5L4lmDYPo54TZvyLxLuqNUKeYmJdCjIY28QYCLwDDqEmRCdhIl+LGi13KJqdEeNjkdPaGEJvdBfuXznuSm6TfaaqX9VQM5r1GEhPIAk2v2DnGb1My3nmj1qFGa+zdLXiCzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vFgGuXJE0tpTM+thhrbPLQMOpHcwVPsUbF5LY8uPQ2c=;
 b=nKhy6/j2cJVD4fT9k6G8oMAgMJNUJ93ls9IXD6nMExlQLdxvVRdEuV66zaVENmXGOHYMeQVrQwkiim0nD+3kKRVR0a5hl+/eDEJfO6HlmXYc3WXRgQXQU3CjPS+cin1145SNxkGlhNERaUtHccqWgCSPCcuAu9fmGZIdqILmURIRHiuUr0pSyGhlnxhGWk4vJr+NxgC8sA/oPi8W0/d4pXdVG9CU1G2jvWoHrvG3fYX6VgD7Z3ej4GIGsl3tJwXmm7YdDzF5Xih42irt/6h7KEQqUj1XcMNsH7QbcpEOxzQUG5t2GYpTut8gX69OshRerzd8Lmz5t2lZKmPRbQEcNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vFgGuXJE0tpTM+thhrbPLQMOpHcwVPsUbF5LY8uPQ2c=;
 b=MccJuzw6rvDnTaYI/HSG1CD6ReQriuOn0D99914E1i+cxO4KTsfbHqk8hmHuwASTaXBUD5cVYfYLew0iWSkrat3TL/aFMs3wcVN7QjqewBBQ0j+FwFRGtidD9Fp91y8rYqkWb9OmWU47pLxuqsJ+wHknO7hRx2uiI7LYiEFosn3XxiFxv5q1P+y9kiUBl3tM6oyxh4VolG/tliSlp8I+oAbPbEvprM1bO0h9Sutqel7zj/sNVXo6578hwWO9lI6D8I+YwWXP8M0aQPxpOQGIJSzI8SYJcegRYqoJHh5AjdLP/7zD6HZ2Z9Bph6A5PtN1kNrHnQaDEbgTC1rWFaA/QQ==
Received: from FR4P281CA0421.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:d1::6) by
 AS8PR10MB6245.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:54e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 13:21:47 +0000
Received: from MI3PEPF00008494.eurprd03.prod.outlook.com
 (2603:10a6:d10:d1:cafe::2) by FR4P281CA0421.outlook.office365.com
 (2603:10a6:d10:d1::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Wed, 9
 Dec 2026 13:21:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008494.mail.protection.outlook.com (10.167.240.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 13:21:46 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 14:22:56 +0100
Received: from [10.48.86.251] (10.48.86.251) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 14:21:45 +0100
Message-ID: <00df3c67-e70a-4aa5-9dec-c5d5709f9cd1@foss.st.com>
Date: Wed, 9 Dec 2026 14:21:45 +0100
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
Subject: Re: [PATCH] usb: dwc3: cascade usb-role down to the phys with
 phy_set_mode_ext
To: <Thinh.Nguyen@synopsys.com>, <gregkh@linuxfoundation.org>,
	<linux-usb@vger.kernel.org>, Marek Vasut <marex@nabladev.com>
CC: <linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>
References: <20260817163101.6203-1-fabrice.gasnier@foss.st.com>
Content-Language: en-US
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
In-Reply-To: <20260817163101.6203-1-fabrice.gasnier@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008494:EE_|AS8PR10MB6245:EE_
X-MS-Office365-Filtering-Correlation-Id: af8858c9-0755-4df0-bbcb-08df55f76014
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|376014|22082099003|18002099003|261028144727099003|10067099003|261026140227099003|261102123227099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	XtKi3463i8F0H+7wZ7eccKTXaOzePiQ5z3YruN1o+AGdrLYcfGmH0C5HOCTQIV2saT9LVs+Ctx6dFIsywfiRvkO2H37PrSksU4KYfbX9lcxUQOakJLS0oNh1VoAJJVN3OjHwpwSaIWEuIfoL405MX/UrGQQhdXA7Z+XuSF792cwcQRo6TtjpWYSJnObOxJRzgbW84tjaBzjXKp8g0WKlOIMdIgV+OWQ1sXSqkXiSEbhgdMQh3hS4PkJ0CVCgu8CGHD4oMexLu+f1cglZdGYNQkYhepWU4ssGVzBMioFBdpv4STaIQgKCfTZGFAUQcmvfgTNZ6O99E7A2sTGEa22lWQSggF00rXRuqx6+WR35Bru9YGkcay/BHwo6hAzejJKvwqUdXXBxVCYLGA+nyz9n4XTP+et716eE9vPfGZ9oSko3Ki2XevVt7aINEr2YsmSu2YazeyPL9PFgJeVJyN6A7QpktdSWGIxvZ/Bl9/B46tyvlv0R7gatJttxkd6QF9ImgJ1gleAC7LBevwMtYVuLGGinl7cwm2bpdrZSKe5tKAJMntgkyNbeMazz7hrSF1iYXtD3tw4PuWABT6KPS/WKUxZk9vQfQowima6CK9lUYYnj4wdOOpQSkJv9g38OebWVKl6ZwmgmGkHl35JK1tI2vEYKOUCGUv1S6tM83HApIO0=
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(376014)(22082099003)(18002099003)(261028144727099003)(10067099003)(261026140227099003)(261102123227099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	v9HIxvC3pkV/yOnp43yi6nbSf5NsJOFJJ8HlimfPr6SiWV769xUZXn9oq06WKmamtNk0oGG8NUspHWWwxekvTqW6/VNPV/M+WQuKMrsXlyO1bbLMxONRjTqlaanMSfG6bDcnTap09E+qMD2nYtVbw0ds40byWAXnVwkePQFE+DWpZMI1Ke+DDqObUe1mMpqMyXv8E9Img98vOmXT+oOc86D5CSSuaoFZsDQyOxWl9h9lDQWHih7Qh4T7y+19whOb456SnXbFEyeKKCfaIHZvbtHrR+NvlcTiPn+GD7vg2m8cCQRxlt9EOLqiL5+OexjpkNJxIGlfc7nFajKCpIi2KmghEavz6rNAkbXsbefOqbfnXt1NEbjLQypdcmTEQ50DwkPU1tx6GuTckdbh+89BLJFhapt2DOhQ2ls+WHrEiMNHmtYPEk/sx2iwrttctfvM
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:21:46.6472
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af8858c9-0755-4df0-bbcb-08df55f76014
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008494.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6245

On 8/17/26 18:30, Fabrice Gasnier wrote:
> From: Pankaj Dev <pankaj.dev@st.com>
> 
> dwc3_usb_role_switch_set callback provides usb_role data for
> each cable change event, usb_role information needs to be passed
> to the phy interface (phy_set_mode), each time the event happens.
> 
> Currently usb_role "none" is not used, also the phy_set_mode is only
> called when there is a mode change.
> 
> Modifications here pass the usb_role to phy_set_mode, also phy_set_mode
> is called each time the role switch event happens.
> 
> Aim is to support role-switch for stm32mp25, to properly enable/disable
> pull-up on D+ and Vbus valid entry of the PHYs depending on usb-role:
> USB_ROLE_NONE, USB_ROLE_DEVICE or USB_ROLE_HOST.
> 
> Signed-off-by: Pankaj Dev <pankaj.dev@st.com>
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
> ---
> Tested on top of:
> https://lore.kernel.org/linux-phy/20260816213849.1044073-1-marex@nabladev.com/


Hi Thinh,

Gentle reminder, could you review this patch ?

Best Regards,
Thanks,
Fabrice

> ---
>  drivers/usb/dwc3/core.c | 44 +++++++++++++++++++++++++++++++----------
>  drivers/usb/dwc3/core.h |  5 ++++-
>  drivers/usb/dwc3/drd.c  | 10 ++++++++--
>  3 files changed, 46 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index ceb49f2f8004..82a061e0d5f4 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -184,8 +184,27 @@ static void __dwc3_set_mode(struct work_struct *work)
>  	if (!desired_dr_role)
>  		goto out;
>  
> -	if (desired_dr_role == dwc->current_dr_role)
> +	if (desired_dr_role == dwc->current_dr_role) {
> +		switch (dwc->current_dr_role) {
> +		case DWC3_GCTL_PRTCAP_HOST:
> +			for (i = 0; i < dwc->num_usb2_ports; i++)
> +				phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
> +						 dwc->submode);
> +			for (i = 0; i < dwc->num_usb3_ports; i++)
> +				phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
> +						 dwc->submode);
> +			break;
> +		case DWC3_GCTL_PRTCAP_DEVICE:
> +			phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
> +					 dwc->submode);
> +			phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE,
> +					 dwc->submode);
> +			break;
> +		default:
> +			break;
> +		}
>  		goto out;
> +	}
>  
>  	if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
>  		goto out;
> @@ -249,9 +268,11 @@ static void __dwc3_set_mode(struct work_struct *work)
>  				otg_set_vbus(dwc->usb2_phy->otg, true);
>  
>  			for (i = 0; i < dwc->num_usb2_ports; i++)
> -				phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
> +				phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
> +						 dwc->submode);
>  			for (i = 0; i < dwc->num_usb3_ports; i++)
> -				phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
> +				phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
> +						 dwc->submode);
>  
>  			if (dwc->dis_split_quirk) {
>  				reg = dwc3_readl(dwc, DWC3_GUCTL3);
> @@ -267,8 +288,8 @@ static void __dwc3_set_mode(struct work_struct *work)
>  
>  		if (dwc->usb2_phy)
>  			otg_set_vbus(dwc->usb2_phy->otg, false);
> -		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
> -		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
> +		phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE, dwc->submode);
> +		phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE, dwc->submode);
>  
>  		ret = dwc3_gadget_init(dwc);
>  		if (ret)
> @@ -287,7 +308,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>  	mutex_unlock(&dwc->mutex);
>  }
>  
> -void dwc3_set_mode(struct dwc3 *dwc, u32 mode)
> +void dwc3_set_mode_ext(struct dwc3 *dwc, u32 mode, int submode)
>  {
>  	unsigned long flags;
>  
> @@ -296,6 +317,7 @@ void dwc3_set_mode(struct dwc3 *dwc, u32 mode)
>  
>  	spin_lock_irqsave(&dwc->lock, flags);
>  	dwc->desired_dr_role = mode;
> +	dwc->submode = submode;
>  	spin_unlock_irqrestore(&dwc->lock, flags);
>  
>  	queue_work(system_freezable_wq, &dwc->drd_work);
> @@ -1628,8 +1650,8 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>  
>  		if (dwc->usb2_phy)
>  			otg_set_vbus(dwc->usb2_phy->otg, false);
> -		phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
> -		phy_set_mode(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE);
> +		phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
> +		phy_set_mode_ext(dwc->usb3_generic_phy[0], PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
>  
>  		ret = dwc3_gadget_init(dwc);
>  		if (ret)
> @@ -1641,9 +1663,11 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>  		if (dwc->usb2_phy)
>  			otg_set_vbus(dwc->usb2_phy->otg, true);
>  		for (i = 0; i < dwc->num_usb2_ports; i++)
> -			phy_set_mode(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST);
> +			phy_set_mode_ext(dwc->usb2_generic_phy[i], PHY_MODE_USB_HOST,
> +					 USB_ROLE_HOST);
>  		for (i = 0; i < dwc->num_usb3_ports; i++)
> -			phy_set_mode(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST);
> +			phy_set_mode_ext(dwc->usb3_generic_phy[i], PHY_MODE_USB_HOST,
> +					 USB_ROLE_HOST);
>  
>  		ret = dwc3_host_init(dwc);
>  		if (ret)
> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index e0dee9d28740..6da52676ba3d 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h
> @@ -1244,6 +1244,7 @@ struct dwc3 {
>  	enum usb_dr_mode	dr_mode;
>  	u32			current_dr_role;
>  	u32			desired_dr_role;
> +	int			submode;
>  	struct extcon_dev	*edev;
>  	struct notifier_block	edev_nb;
>  	enum usb_phy_interface	hsphy_mode;
> @@ -1589,7 +1590,9 @@ struct dwc3_gadget_ep_cmd_params {
>  
>  /* prototypes */
>  void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy);
> -void dwc3_set_mode(struct dwc3 *dwc, u32 mode);
> +#define dwc3_set_mode(dwc3, mode) \
> +	dwc3_set_mode_ext(dwc3, mode, USB_ROLE_NONE)
> +void dwc3_set_mode_ext(struct dwc3 *dwc, u32 mode, int submode);
>  u32 dwc3_core_fifo_space(struct dwc3_ep *dep, u8 type);
>  
>  #define DWC3_IP_IS(_ip)							\
> diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
> index f3e37d383627..55533b2d2343 100644
> --- a/drivers/usb/dwc3/drd.c
> +++ b/drivers/usb/dwc3/drd.c
> @@ -447,6 +447,7 @@ static int dwc3_drd_notifier(struct notifier_block *nb,
>  
>  #if IS_ENABLED(CONFIG_USB_ROLE_SWITCH)
>  #define ROLE_SWITCH 1
> +static enum usb_role dwc3_usb_role_switch_get(struct usb_role_switch *sw);
>  static int dwc3_usb_role_switch_set(struct usb_role_switch *sw,
>  				    enum usb_role role)
>  {
> @@ -469,7 +470,8 @@ static int dwc3_usb_role_switch_set(struct usb_role_switch *sw,
>  	}
>  
>  	dwc3_pre_set_role(dwc, role);
> -	dwc3_set_mode(dwc, mode);
> +	dwc3_set_mode_ext(dwc, mode, role);
> +
>  	return 0;
>  }
>  
> @@ -505,15 +507,19 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
>  {
>  	struct usb_role_switch_desc dwc3_role_switch = {NULL};
>  	u32 mode;
> +	int submode = USB_ROLE_NONE;
>  
>  	dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
>  	if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
>  		mode = DWC3_GCTL_PRTCAP_HOST;
> +		submode = USB_ROLE_HOST;
>  	} else {
> +		if (dwc->role_switch_default_mode == USB_DR_MODE_PERIPHERAL)
> +			submode = USB_ROLE_DEVICE;
>  		dwc->role_switch_default_mode = USB_DR_MODE_PERIPHERAL;
>  		mode = DWC3_GCTL_PRTCAP_DEVICE;
>  	}
> -	dwc3_set_mode(dwc, mode);
> +	dwc3_set_mode_ext(dwc, mode, submode);
>  
>  	dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
>  	dwc3_role_switch.set = dwc3_usb_role_switch_set;


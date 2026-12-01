Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147900;
	b=IFHs2jC2ZX93DwDphWUXrcWYx26A/H6bxIks0nnO1vO51mAmG7OhJrZ8gwyDA0FuS5Cx
	 KbS4xviCXvoLSFju0zjqEkL85tcrR53MVbeTo+WUrC+zQPXx/TtIM07BmvWfVoJX34WXG
	 xcp/x266pe9pEI3BSPu5njFCy1cyVAf3Gs+35FfmFA1ZGaP+wccMYln7W1sU2eiAHrcXA
	 3Giw4sLtdZwxO7e88+UIcI/7JMDs0TPg2a3AOFRQEBieMoyyNY1LoxhfDRubgA6+w8R3G
	 6UyeHxpPcPznT6KabQbYtZMSj6flzLDNQcUyhtM8cIY+s2k4MXVBN3YGOH9jFywX7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147900;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xe19ZJIUKSRT1m6sOCLtV16DOjDFIEmUIpru9b7xKJQ=;
	b=ym3gpmIRw9bWiJ1B3OYEmlafXfcRSLexDHIuSpQtFyd0gjvg9Uqa9K83kiK6Ga8f16lP
	 wYNXMxEVjoYoJLAngylYTy2/YH3PAzn27VxbCjCUH9thEorSNZmQif+OFJLZvzzL9l3F2
	 7U0hL+SbtRfusna0gB43U7nU/xpY+MKhILqeJCy9rL6ID34Z+XY4y80oPaldfqlmeak5O
	 QagCCFQ+lMXx9RVhGgu3O4yxIuiSSdt/VD8M1y9vJ/YrHdlB3B1kDWJx3ayoXVMq1I8Of
	 u1apAps2WBgDyRWiBJkK77g5RaAXthy7hrqQddp7NFuuOXbpEinh218QtOBm0mXkznw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Lr66HLxh;
	arc=none smtp.remote-ip=95.215.58.55
Received: from mta1.migadu.com (out-55.mta1.migadu.com [95.215.58.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBF4606A325
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBF4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Lr66HLxh
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/74EB8mnnnmMnfHZCM+jZVfaqjV388LTtcLZN+jXiDA=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796147896; v=1; x=1796752696;
 b=Lr66HLxhLW2s0lz8amkn40IJxG8wNWJSjI22YusbAjSsX8azUl693b1dwEQ6G6g/BUa21BHM
 ZKq8oDrtS4ywQgRN3Dw6fFL3VzTW1i/qJZktD3X+rGPh1ZXBmj2nwnMie7D8efqQJg+XCWMvPDC
 UOhW9FOSjU5Md+PpMwc5gA5/4CxKCWgQyQZWxCjboVZ+Qh1Esepw3Iyzqi4rty/yKXsG/t6dGqu
 Mte03tTt0wx4JFDOHbVBDSLrCtDryLh5y1QKzJupunVGmjq9wKXQVGgbgSdgdDWCAAMqFEmYYUE
 T/xXxk6gX8TWM6yHzfN4+sJEUeVEaJCrFXx/fVg0fLeqQ==
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 273f106e7cea212e;
	Tue, 01 Dec 2026 17:58:16 +0000
X-Mizu-Trace-ID: 273f106e7cea212e
X-Migadu-Flow: FLOW_OUT
Message-ID: <8ce228b8-b148-4454-866f-64099c34e9ac@packett.cool>
Date: Tue, 1 Dec 2026 14:58:08 -0300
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
Subject: Re: [PATCH RFC 2/2] usb: dwc3: qcom: Vote ICC DDR bandwidth based on
 connected device speed
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pratham Pratap <pratham.pratap@oss.qualcomm.com>,
 Jack Pham <jack.pham@oss.qualcomm.com>,
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
 Peter Chen <peter.chen@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-dynamic-icc-voting-v1-0-1a05a5320adc@oss.qualcomm.com>
 <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261130-dynamic-icc-voting-v1-2-1a05a5320adc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 11/30/26 2:41 PM, Krishna Kurapati wrote:
> In host mode the actual transfer speed is not known at probe time. The
> DDR interconnect bandwidth has historically been voted at the maximum
> (SuperSpeed) value unconditionally, wasting power when only a
> Full/High-Speed device is attached.
>
> Add a USB notifier that fires on USB_DEVICE_ADD / USB_DEVICE_REMOVE for
> devices directly attached to the DWC3 root hub.  On addition, inspect
> all USB 3.x root-hub ports via xhci_portsc_readl(). If at least one
> SuperSpeed connection is active, vote SS bandwidth, otherwise vote HS
> bandwidth. On removal, drop the vote back to the idle/unknown level.
>
> [..]
> @@ -749,8 +828,12 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>   			qcom->current_role = USB_ROLE_DEVICE;
>   	}
>   
> -	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
> +	if (qcom->current_role == USB_ROLE_HOST) {
> +		qcom->host_nb.notifier_call = dwc3_qcom_host_notifier;
> +		usb_register_notify(&qcom->host_nb);
> +	}
>   
> +	qcom->dwc.glue_ops = &dwc3_qcom_glue_ops;
>   	qcom->dwc.dev = dev;
>   	probe_data.dwc = &qcom->dwc;
>   	probe_data.res = &res;
> [..]

Seems like it might be registering with a NULL function ptr or something?

CONFIG_DEBUG_NOTIFIERS's `!func_ptr_is_kernel_text(nb->notifier_call)` 
check fires when busses are probed upon booting:


[   17.606811] xhci-hcd xhci-hcd.1.auto: xHCI Host Controller
[   17.606825] ------------[ cut here ]------------
[   17.606826] Invalid notifier called!
[   17.606833] WARNING: kernel/notifier.c:80 at 
notifier_call_chain+0x80/0x1b0, CPU#0: kworker/0:0/10
[   17.607029] CPU: 0 UID: 0 PID: 10 Comm: kworker/0:0 Tainted: G     W  
          7.4.0-rc5-next-20261130-uwu+ #250 PREEMPT(full)
[   17.607034] Tainted: [W]=WARN
[   17.607035] Hardware name: Dell Inc. Latitude 7455/0FK7MX, BIOS 
2.13.0 09/19/2025
[   17.607037] Workqueue: events_freezable __dwc3_set_mode
[   17.607045] pstate: 61400009 (nZCv daif +PAN -UAO -TCO +DIT -SSBS 
BTYPE=--)
[   17.607091] Call trace:
[   17.607093]  notifier_call_chain+0x80/0x1b0 (P)
[   17.607097]  blocking_notifier_call_chain+0x4c/0x80
[   17.607100]  usb_notify_add_bus+0x28/0x40
[   17.607105]  usb_register_bus+0x88/0xb8
[   17.607111]  usb_add_hcd+0x144/0x4b0
[   17.607115]  xhci_plat_probe+0x4f4/0x6f0

...


Thanks,
~val


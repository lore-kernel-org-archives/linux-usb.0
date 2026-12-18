Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594963;
	b=gkginKxh25Gwo+B3/JrB9Q/ro+4lNG4oF962l0MLP+es5VxVMs2EJx3z8/0WfmWxgxN/
	 lKci/BQ+jEHDRdKldG1UuhuFUeG8e0Hw1UvYmPXWbgTkj4dvu54VjubX7xFD41+0ac/lD
	 76RJOLgk8LLLSvdZsyChTDWKcH12aQL8m1gBE64gpSn7XiHtj2X/KbhqM9QS1oe8sly+2
	 yxr1UxLcrqNv2mnbCj4Iae8RfjbI4clN5w0eKj2SRSqCsJHKJrvXupPhMl0VWQvy7U25t
	 26WlvbUWl165QYn25bE14yvJ/J+UEdftUGcC3HJ4sfpOClNfi9zBo9/os81wx2108Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-CO-INDEX;
	bh=qMoAxiy7EEyUOXnT3Dl/gzJMJhWFjhpjOwNDPZ2AlfI=;
	b=zJR/W8iLaMdsXwFyfeczge1umHLHQd9gwXvNzSB+hYoAhSucCCO7OP1BbVOPa1Js95Nk
	 PIPeLfbNrUFflsC37dLaxKt+QtZxPO+rFIf6D5Cl8WNoCwIPEWpaL7wWUvXcagwzCWsIi
	 fB1SSagpyeL5AmotKveRfBbvsPQ1v8eY3GeRtaHfh68yTDfmRSxX7VOgpboBfi0Kxyt2H
	 cMSlKzEmGejLERAiSrDGKEnjaO42QnWVs11L+OR27klJwgyiWJLegY2uWu2FlY+m93bog
	 23DpEl50SK2kpf4augfXkcSdFOE/CuINE6doA9oL47FId/xU36IQJaen7kIRDXqscHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=krc.cc;
	spf=pass smtp.mailfrom=krc.cc;
	dkim=pass header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=LC2QiR2P;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F33C606A68E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F33C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=krc.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=krc.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=krc.cc header.i=christoph@krc.cc header.a=rsa-sha256 header.s=20250425-j9c1 header.b=LC2QiR2P
Received: from smtpauth1.co-bxl (smtpauth1.co-bxl [10.2.0.15])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id DC87DD75;
	Fri, 18 Dec 2026 12:55:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797594950;
	s=20250425-j9c1; d=krc.cc; i=christoph@krc.cc;
	h=Content-Transfer-Encoding:Content-Type:Subject:From:Cc:To:MIME-Version:Date:Message-ID;
	bh=qMoAxiy7EEyUOXnT3Dl/gzJMJhWFjhpjOwNDPZ2AlfI=;
	b=LC2QiR2P/MX/9tuMpnYmeP0qiOcnPsgNXAx4kRBYpXi8hU5KxIZcj8PbSY745lD0
	jnNUXwaGt5QL0imuLIrZOZ20rLYF1Y/gOHlz6a9veFD1+bjM+rjHfonLVpNo29rHFOR
	sDmiTuk4jOg6KJB/U5Gvxn+fWOQwXkN5SDzhh5Za8yS185BQKLUA6WDp0kPJoxdxudL
	SEQm3O52sh6F1yC5FaeFX1ecpNek6z4w0UeoYjeDuLoRbwoy/wUHbWG3l5oGu9g5vfJ
	rdC8Pw4JJD7rWtX5PrgmlMbtVyEoCbOI4CLfhuu5ZOVanQVeR0gzBiMsolI9hGL8BPo
	M6hj60AsCQ==
Received: by smtp.mailfence.com with ESMTPSA ; Fri, 18 Dec 2026 12:55:49 +0100 (CET)
Message-ID: <caba4f94-7995-4e11-898a-f282c76cda21@krc.cc>
Date: Fri, 18 Dec 2026 12:55:50 +0100 (CET)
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
Content-Language: en-US
To: linux-usb@vger.kernel.org, regressions@lists.linux.dev
Cc: Rishabh Jain <rishabh.jain1198@gmail.com>,
 Mathias Nyman <mathias.nyman@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: Christoph Krc <christoph@krc.cc>
Subject: [REGRESSION] xhci: UVC webcam broken on AMD 800-series chipset since
 "usb: pci-quirks: always assert xHCI OS ownership"
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CO-INDEX: ovEb4rsAiQEUdpCQcx8SwnAvPKIaSuiGnsVHvAu9sN8=

Hi,

commit 5550405351199fe78f4a3cd606c07f5ad7220e1b ("usb: pci-quirks: always
assert xHCI OS ownership") breaks USB 3 UVC webcam streaming on AMD
800-series chipset xHCI [1022:43fd] (ASUS X870E-E, Logitech BRIO).
Fedora 7.3.6 works, 7.3.7+ fails with "ep 2 status 13 not part of TD".
USBLEGSUP goes from 0x00000801 (7.3.6) to 0x01000801 (7.3.9).
Same report from other users: 
https://github.com/CachyOS/linux-cachyos/issues/1159

#regzbot introduced: 5550405351199fe78f4a3cd606c07f5ad7220e1b

BR
Christoph Krc

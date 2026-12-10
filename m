Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894136;
	b=AHJrlmEWbNSrPjupCL43YDfIV5KrUvV6TWNVhCFFxBF8QKQNSdTv3UGRxCMPasKlnvMM
	 5+uS8yELDjA9dQ5Znt/ek2XWh+9o0kN/mhwFsRMC4WZhYjA/XJzk8EPcSSCtGEpEFd622
	 StWYIKcGz61m3dyWeCTPpqwucAr783bjdqMP0oyJszxsNEHOJ1A/QZG/dWIcOPzbvEvqa
	 A3UZ04olBFVeli5FlCTHm/HLEdRHZ6rEDwPMhki5WV+3xFwvipmaFvOLqch5x7yZeC9SS
	 p3q/squk9ml7ys7RgEG4ifmvZjwocALCGpZax4pO8yvY9qY4DQMipC09lclsE5y6xGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894136;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6L4umiUEEryzIlrFangp8UxwFNFMYKqJBtz4yAOlg6s=;
	b=SNKnXgqV3Y3DvAH4ZXJC1nCasJf3CMIpEhjPAdu/gKTV/8gz4D1iuv+4J6bHXAOzoXDo
	 lylOH4Uqn1CcSSispkVw0mIYQrhpho+Bmf5jBeu908v3+LGVSys8mBV6Y9OtqaarPyvRg
	 qRPr1BDr0XfhAJFCeyAFovN5x8UJT1cnUIBKXjmKaa6NRYhvmADAuXwtYPMT3Rk7ZJa40
	 BjZbWck0htU2je3fIdPTsu33wq0oj97ZN0Ww0ueHL0i0kQLDXyeuPTYPYMaXP8Qz7ubuA
	 H7Va4pCDnNCDqkNf2BvvPqWdJxVgtF23c58oBooblx0f0TcRaoOPXuffDyfrPG71JBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E00606A338;
	Thu, 10 Dec 2026 09:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E00606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Thu, 10 Dec
 2026 17:15:28 +0800
Received: from mail.aspeedtech.com (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Thu, 10 Dec 2026 17:15:28 +0800
From: Joe Wang <joe_wang@aspeedtech.com>
To: Jiawen Liu <1298662399@qq.com>
CC: Neal Liu <neal_liu@aspeedtech.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, <linux-aspeed@lists.ozlabs.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: fix probe error cleanup
Date: Thu, 10 Dec 2026 17:15:28 +0800
Message-ID: <20261210091528.215924-1-joe_wang@aspeedtech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_6E0FD0F7F7BD32B33EACC80AB25B97C26905@qq.com>
References: <tencent_6E0FD0F7F7BD32B33EACC80AB25B97C26905@qq.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jiawen,=0D
=0D
Thanks for the patch.=0D
=0D
This issue has already been addressed by commit 97cee53a94be3=0D
("usb: gadget: aspeed_udc: check endpoint DMA allocation").=0D
=0D
https://github.com/torvalds/linux/commit/97cee53a94be3bd4fd8fbed6071bd2f32d=
ad1ab1=0D
=0D
Thanks,=0D
Joe Wang=0D

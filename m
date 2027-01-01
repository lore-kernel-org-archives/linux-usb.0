Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796138;
	b=OaM5LQR3ClPqwfg0AVktpPzTf9sDgyQSbnbIkF896a1ocPZPA78mtNc1uaHd2XEkbYKF
	 XjdACHIWAOZvySH7/pcTbZDMlbELvrgFxGmmdOPvQVPc4JP+TWGXuBdJCdfqQoQMQo9WC
	 3NwJgDVwzFqs+u+Q828VWCOZb3YXs41ZMae0XLoKR49lGxhbutwz9b6oFuwx53fjYWxnD
	 1PzapYvF+JdreW0RloA5wasBLAkJv8ftWZfsTqHrAG0fpsQlOnDFAMqlpl+nWwEksUYXe
	 se2NO8zNcJWTi4cQkeJHnv/Z7n/DGMfpurj7Ij1GwFj/sw2SZu66dHkaVkYqwBXwoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+AV1jXXlruhm5EVnWWTMQX6lGjaJCFW4PiECD3CRg7I=;
	b=Dw2uH+N6RjANLL7Z1pDBllRe/XTf8qhsNZSHXn2xn5o0wXRxhS++iMrvZ+OmJByqCnGz
	 3WovKJJnCUu9p9lr2c+ImWDMgUAPoPFsVB2qTE1OZZYVHWEpIMtLR+Mu1QjpRqWHIma9i
	 VJ4jr3P8ubFHEOOWUu+zhtbA+6z/Dyu4jjn9RlrIgqFgM+cRU4DIGHzsfiuLyO2cCoLD6
	 w05ZtHNfpFFAoiOA79zcaPoEXUdit1bZUPNei8wtp1imzPYniG7i1ECodbNjWlEN3TCbA
	 hDFnEWyH93E1xqT6WGfglZryeg2PYdGMgPn8Jb7Ud0T8RvSIQ27meeTr8YqLj7YWhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="qZ2/JwDf";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FCB6606A31F;
	Fri,  1 Jan 2027 09:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qZ2/JwDf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=+AV1jXXlruhm5EVnWWTMQ
	X6lGjaJCFW4PiECD3CRg7I=; b=qZ2/JwDflOmKclTSgwAsWsXp4pkhmNVcIk+dn
	HlPn3kviMeIry/dqJ540I9XJUlbVuzhRFjLJ3tt3KB3GZHskb942y7Uf3pPhnHQu
	z728qfA/vOYCymSOQyRgJhXM1tNWAVPZjMv/IzYX67PgrMECOVFWiSv8FBNZh7Wl
	gFN6/Q=
Received: from [127.0.1.1] (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXljpZczdrpXC5AQ--.653S2;
	Fri, 01 Jan 2027 17:35:21 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, balbi@kernel.org,
 heikki.krogerus@linux.intel.com
Subject: Re: [PATCH v19 0/3] usb: roles: support two connectors sharing one HS
 data bus
Date: Fri, 01 Jan 2027 17:35:21 +0800
Message-ID: <179879612125.2089501.12681367444182852555@mail.ustc.edu.cn>
In-Reply-To: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261229032908.1239380-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgAXljpZczdrpXC5AQ--.653S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYH7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j
	6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gc
	CE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxI
	r21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87
	Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7Cj
	xVA2Y2ka0xkIwI1lc2xSY4AK67AK6r4fMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4
	kS14v26r1q6r43MxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8xsqJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2s1lCiQ9gAnsm

> The NCM gadget enumerated at high speed on both ports. During three
> port changes in device mode, kprobes showed no gadget reinitialization
> or DWC3 soft reset. In host mode, the same flash drive enumerated at
> SuperSpeed on port 0 and high speed on port 1.

Please hold off on v19. The tests didn't establish that the first
session ended before a waiting port took over. In patch 3,
usb-hs-mux.c:126 switches D+/D- before the role check at line 140.
If both ports request the same role, the controller isn't notified.

Assisted-by: pi coding agent (LLM) for test review and drafting


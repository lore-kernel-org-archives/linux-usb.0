Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950370;
	b=sPJHz2UUvywCwG77YqsDkvwwVsEMjEmTsHtbbQaIFfgRVR3w8yYv7dg5jNCK4/xeOl9d
	 duo1xfRZHMw1XDk0bWIEcEtJSp5OY3YXh+6T4kMSR3Yvtpou5jT77MBjFmnZw8hsrzrLg
	 S6XcZXdKC5XQ4TyotNAea56ecObGX50cUcT1jTpcVEGufo9EZ2C0Pj3xMRTl0WwVSTIYB
	 ahAaVyqmSacseY6YMp6hAsXGpxAx8E0o6GaQW42VTTF9Rc6+ZqhTJ95Nes7tX7zlNnXD0
	 5GOiVr6B3lXx1QUy6ffHyuanLdXMi6riDSjLi5Nlz84NoPJ16a5LMnJvaPWNmvE/UPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fuorYLBGLs/L4+CZyywIvjcV5oXIzcNFsy9CqpbKPY0=;
	b=5pjVThdGgBl/j2+SEPHwKTq1PZdXwBGh0YuKzXBVVsz/iVQldZ87SxEcsx8CNbVXA+ht
	 tW5b59w55NVOlJ2pTIywDR22UCspja6fo1pKTbsil9x4WsXcB//+WuJlQY7ZVUDZyMXG1
	 T8X9W45TFa96l/jTZWBGOuJ8mIOwMTWkbjtMGl/0kWXSEbj5F0O/VB6swqG6G2M7j4nJ5
	 ML0MLTEoAAqPcx+MpnLD5xuo/ffTT/5g+Hdf8R6k7PIhNs9fy7mx0RsAefP39JF3yxlcc
	 E1TIPkPJ9E7+usHRm3pD5Sj0mR7Cszm9qmv5kUkIKV0sb6F2DSGS7/lQ4nM/XBxDOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUSxdUB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616EB606A339
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUSxdUB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E4F1F000D9;
	Tue, 22 Dec 2026 14:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950369;
	bh=fuorYLBGLs/L4+CZyywIvjcV5oXIzcNFsy9CqpbKPY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUSxdUB2S30qG4f/Bt1g2yxOymABW1IgoIAB2JzIbOC7A/kDPohZRh3OCwJM+4qzz
	 GZWCQ7EuxAXyXRYOvz3TN8Y7DAfPzLHhmdaydUrpPWZj4yD+n19XOFkqTYSMgNfMU/
	 mWHodUudvizjMVk12GXYawmK3CgnCOyCC7q2Tic2rSio5b8+uRikmP3hTZhjRBt1Xw
	 VfL+f9WkJ02DJ0Fm2OtzbYfcX2200otwRpuAzjVQHKrNSIGMdVKM3AWSqlRKaRyaWF
	 zxksOWZIboNaDkr5Efwwsd314zPN3KWkfW2diNeP5fetD7RhSpPocJmde4xazFQHTe
	 GiWCXXFhN8mkQ==
Message-ID: <sashiko-outbox-284474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] usb: dwc3: gadget: fix request unmap and
 linearize SG requests that exceed the TRB cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
References: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
 <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:39:29 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: dwc3: gadget: linearize SG requests that exceed..."): 4
  potential issues (4 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222142438.3231=
920-1-faisal.hassan@oss.qualcomm.com

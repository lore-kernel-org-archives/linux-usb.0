Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430297;
	b=ga+ZkflvFDjZCXnZ4uImCsCVkIdwZaBmVZx2swQbxkzC+aoJQZkv8n5J6LAC8mxdDMwQ
	 hUbEsRnCB6kcj4BHdWJCypf9qt67tKyTgaQa2uZK2VRJSIZHb0M+824Y9kV5NRidFRuuv
	 ll6R35FZGr7EXudh94WbhE00oYhAFoC6j5NJaNLgXH1/etPP3QBUIPeG3xKhVdLyY0TCI
	 rHumU/LnsfTXDL85WCBmVZtckt8UsMWMEv4kIpC0HHI4P0Jbh5wR17f24Qlk8ZgCVF9h8
	 iKCcY+eiX8+AUTe+biSQRh8cxY19I8/UP3m6EWLAZSKRno1amKpZs0j1y96UIjMbVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YZ01+NS0cNo9aci3pNSd62etWBrTaiFreUVJUxtqRvw=;
	b=Lw/q3lp11lHMmJjtoq1MG7diumiHHNL8Z1AgSEAmY/hVK2WKRWshecMCNLWDlRrK+ZDB
	 MHk2rZ0XKKqYsIqUAbq7M0CVzUaiiLTCfRnz2pnP3oeuZ1xHzAm1ucUToeAJwR9k7BszS
	 b/Gt64hMBwr4KByM7q3f/dRoVDNc58z0cLR+XOT9+Q1jEnjV8spLxbTrllKy1wTZ5fABF
	 RrGoQAe3vt+DAhMsK94XmT0FqV4NgWMwLDJ4Nf1dXExSfAgMgc8sqhLE8PA70sXaCS4gC
	 vZqgLnPdb7JEMjT0fVhCARrwoqDeqNTGjaZ8+jbQsScLmr85gQpAlqZeGIg0Yfu3b5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhqkOQz7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D3A606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 14:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhqkOQz7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9F41F00936;
	Wed, 16 Dec 2026 14:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430296;
	bh=YZ01+NS0cNo9aci3pNSd62etWBrTaiFreUVJUxtqRvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OhqkOQz7bV1dVuuQ/jUNBOV+lwZh8phY4vw4CBYkX5xQ2G3foYr/NTqZIuJdZEgEg
	 V9pJ3SuVjFN3B08LKZ1CXuiTOzBc5CWMub8v76GtKAP/e1JsGmbhEf/cssz5sTpfty
	 UOGAfeQLs7vV11/jaJNexXeMxSNkbRRooxHdUKTMe1gydncZTSXIqPILE5YYv5Y6Yb
	 IAlRJ8qRSqVtN4kkG+0YcH8rszyqLHT1bhg3M/6TWiilLyzC2LGKMsR0dwEJcZtVbb
	 Gto/4fABxQCl2wadWTF4YpIo84zqUL9zt6GqtuUNEsSDO5a4smz60TnkH71ZVHsycT
	 7W+/2s4G+SMmg==
Message-ID: <sashiko-outbox-273170@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] usb: gadget: uvc: resolve linked string IDs at
 bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
References: <20261215094111.20760-1-tkdkei@outlook.jp>
 <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
 <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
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
Date: Wed, 16 Dec 2026 14:11:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: uvc: missing Fixes trailers for cached string ID
  bug fix
--

commit e483ad8f296dd4f4a4cb2e0bbaf925940b46de91
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

> usb: gadget: uvc: resolve linked string IDs at bind time
>
> The UVC function and its extension units cache the IDs of linked configfs
> strings. Those IDs can change when another string is removed and the
> remaining strings are renumbered. A later UVC bind can select the wrong
> string or index past cdev->usb_strings.
>
> Store pointers to the linked strings and read their current IDs while
> binding. Protect pointer updates and all XU, IAD, and VS pointer reads wi=
th
> opts->lock, and keep each configfs string item alive while its link exist=
s.
> This prevents stale IDs and dangling pointers when links and string items
> are removed concurrently.
>
> The pointer-based string-ID lookup follows Vineet Thakran's UVC patches 2=
/3
> and 3/3. This patch adds configfs dependencies to keep linked string items
> alive until their links are removed.
>
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>

[Severity: Low]
This fixes a bug where cached configfs string IDs become stale after
renumbering and can cause out-of-bounds indexing past cdev->usb_strings.
Should this include:

  Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descr=
iptors")
  Fixes: 9963f7440f40 ("usb: gadget: uvc: Pick up custom string descriptor =
IDs")
  Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string =
descs")
  Fixes: cf13d6e4a9aa ("usb: gadget: uvc: Use custom strings if available")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216135805.4798=
19-1-26031212468@stu.xidian.edu.cn?part=3D2

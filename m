Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348555;
	b=gBkkQiZrGL7vZdTtRxaPW4j5iam1+0cqpihiHFbT08VMLJ4u0APg99sNruvdysK+OGpB
	 E923GfnM4d+cpOJ7vJlWrpOTPJ6328Gb1rQWABDWo8NJVhp23hcCjCsLXBedF1IIud47W
	 1ldbc5Jlo3iOudXqhEfFtlJArFxMaLuB/WNxHjSJ6TqchTYFkf8sUAmp72UdHugw+pNFy
	 e+VfngoV1QYKc+mSVAb00xv/tgOmJvYNLtvx4NjXyJbM11WmVWim9ZL1hsURcCWddvHYN
	 n9KM6vOalc5FMXv8k1If21icxstR10IYokDQ24FSQe3C7vw1BBhJPeVwbbE6ZMpAy9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MQfiD0Yw95/YypWJUO9AHVvkoBseunXEDUMxxL08NDk=;
	b=zrVTiNNK+Iu7u0dQOlAKE3bDSrsVVUBqFUG1kDdKKZIr0Gi8LbUlqKSwnxMSK1sSN/Ea
	 PeMF4hB5Qqnyd77HyeFgIlURSXan83K+weXu4U2Ud8OfCGCjIiyn4zUvoEOv+KS3hsWk6
	 nZ7fjeehOpWF/MreLXkFTgka29wBiQHTEpwRvR2Cok5dPnf06Jh3Dvj5Lr1b5fyD4XRxw
	 VVR2o4qwMMkaYEGL2AyphVjtWlVf0gketE6vWgMN1PaY4IMX3LdUL79PckEIWhqIiLmhe
	 p18wAinodTSlyCx3Af706Oor7WbYpa8qlKYAbwVJS3zkJOZdFxYzqTkiR8/Vp+IXtEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Efo4hBVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B00606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Efo4hBVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67B91F00936;
	Tue, 15 Dec 2026 15:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348554;
	bh=MQfiD0Yw95/YypWJUO9AHVvkoBseunXEDUMxxL08NDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Efo4hBVBSu6WjJB5vWhZUYGWFpakbXOwYA4HGD42sweO5+YCQzeUG8oQI/YzeD2gD
	 Dtt6b36Q/tU3hzgY/mONCxseju7IoOkEPVUYTr4xpWPkapkxHDc7dn56pWkfFRct+i
	 8P3oeqM2Q6V0xQljAwRrO5cKIa0pL5EykcQdSCWcoa28h1brFtyfs9wrf7mcQeGtLN
	 ZzR911MwsnjojeuBlaCE68mOvAO0XNImRqGtp3cPUjwG+4FL9ucJcoNPJfdJJ4oczs
	 mEsJFc6/Wk4xe2GDCKaw7xJ2ZyDpHPPLL/AGYFVzHUjoY9qJQ2A9QL4OyeZMRCNLiP
	 zZaHJn82u93zQ==
Message-ID: <sashiko-outbox-270954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: don't build of_usb_get_phy_mode() into every
 DT kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Ribalda" <ribalda@chromium.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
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
Date: Tue, 15 Dec 2026 15:29:14 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: common: move remaining OF helpers from common.c..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-usb-common=
-v1-0-b8cf586ae8a2@chromium.org

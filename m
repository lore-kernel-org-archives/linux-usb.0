Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804128;
	b=JtAHIsdU7ghBYdibCNdOpsFx9XGM7oL/166iNxRtDXjnCKxXo7C0+gO/AOtKzUn9fmS4
	 ZU+xgVSd/F4T6qELGJEHA3oYel2M1qv4CzqYMJSzVt6tEL+b3Ikh/oLshXvQIr0kzGFxX
	 RTqqA110If/T541r4Ao/DPIuwYMbLnS2XJFTLPEMyO1mRZZW/4uyfMKn8Rkc2C6dquBSh
	 OKogH2TrnJvf0ph4TVBvdzY/tMhzH3ckbP2J1YMQwPZvzalfD2pDINrTf4bM2gc69raXa
	 IXxkwo/F+D+uVdHqi79UMStKIoqoUYedVAFH8SZoShQia8//Q0PIgkJlnAE1ZFIkiqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IJ8jMrh49zcRozzA/dLijM0KA9HGsQ4qIOYaebsVQkQ=;
	b=azH9zMz0uKiCw87EdnWoTHm+KRA0Qst/TZJSTWklx5hIumNMVShrHJkUo0hRh+mVSAwg
	 UpPC41K/KkdP6pVkYOq7lJElnC1jscm2D70Edr70e9zL4gfqmDCNNTnzToWsBTGJt2ecL
	 E+FhwHOtK9uUCeU/BXzv4ecOnBPR21V108tPuMAibjOCTHuRqvD7S8AGbq8tSwQRBf8uy
	 cHw4D5jC0S7DhVGWR6YrYhfuutiXrpTMIwIQuPpxUrGCbsNTrAkrXi10Es29KRWEJ6LUD
	 wniJmDRFAZ0yNAyATBiwA+nMjlA+Dx1hm5mjmoaNu7NWz0nYp9WaUWIyTMouhHQdI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XSu71/F3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE0B606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 11:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSu71/F3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B68C1F000C4;
	Fri,  1 Jan 2027 11:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798804128;
	bh=IJ8jMrh49zcRozzA/dLijM0KA9HGsQ4qIOYaebsVQkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XSu71/F3Ut8zZuJ94Csn44b1e1VFZtAeCdLspp3aT1mFlxDUfI64tsiJHE3jz7u6K
	 ach6/d7sb4Am2cro5YE+cfza0IiCBN57kMJV42FxWXEflK2LTHPqyT/lhrVg59Q2fI
	 rtazREMxs7SICtaYlH/uEaT41TXxoJWSRZ9yVVwdUuv8ZKMtFfT4ToY1Vib0GNDNF1
	 HCJWAjXsX+Nq93RGxnpQwXTunCIhvIKH47MB5W6Ltr9Uofr26D591AohP/gIe0EDDM
	 kfNSp1hpTosNn8waZG57E1oWs349bPkSD2gNIq0SkTfx2dj2POGw8ru1oyZDW0FzrS
	 c45AS1hhOysvA==
Message-ID: <sashiko-outbox-294683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] usb: xhci-pci: Power off Apple SD card reader
 across system sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Schinagl" <oliver+list@schinagl.nl>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1798759649.git.oliver@schinagl.nl>
References: <cover.1798759649.git.oliver@schinagl.nl>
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
Date: Fri, 01 Jan 2027 11:48:47 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798759649.gi=
t.oliver@schinagl.nl

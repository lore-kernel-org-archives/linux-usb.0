Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263311;
	b=0K6+qJzJVqul3WMg4Rkhdw9SIGEVpea4irowSF9v9Rw5BOxdxdBxFMDrbi9qodUwXSuL
	 61xWocrXpI4guSQebpuiwp4wXPH7UeM4Ot+Y72vGgLM2m/jS91u0agqWTX1eQyzjTYFID
	 IRipmY8Y1Se1QP9ibftRNVyhQkJ363BntkwbuQtwhOnA1uf1mR1k5rdl35VMhUmv1AzhY
	 arKsMb0rTVQBXDfkvoOylIu7i6i/cRVSOUl5RbuXHe6Y9HYHnwPmB65MkZ5li0dwMak7C
	 A7G4AVpBDUcMyCUbYBn70+pWPepccqYi8Ab5LA2YymOs/HImxxRdDOZnzsSkNDwG4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N0IdKc/iz+RfuQ0EG8k5sWmRBRz0YPnW+SUmtWs95OE=;
	b=V9nC8WAXv1fz0buRsfzZrdLTVJ9dSfoCzbJckd7TdB67UyA+s3+HSVm5TUDtUlW4FJy/
	 M4FtfL1r2sEJGpE7uRMTNB4w4S8I4KZxm6vGEl+vFJnEzHSOZpjsp1LwSNsN6F+JkViFX
	 jcXAqXsOqeoUcISoRTsRO1Zb6hrSVCg0C2KUh4uxO3B2e6NCOGrXjmnj0FQgBRTdZ5Jzi
	 TUUeaLy3UijrUiMKaDLIHFT6bvBFKRZ8c2BfC1PDZ+InWkpwSr/8EuTVrpC2aUU3zZrCj
	 vFH0a5SK8Bnqt4BL7itk1QgiDmvzLZb/99xqFnOFP3ubHtVHSggKLA4i/nRSVB+c/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/Xe4cTB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADF8606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/Xe4cTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02141F00936;
	Mon, 14 Dec 2026 15:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263310;
	bh=N0IdKc/iz+RfuQ0EG8k5sWmRBRz0YPnW+SUmtWs95OE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/Xe4cTBPi9HZvnpvz18HijrrqJG5LSgCATeO4iD6wtF8o+c/D8J8DbB/tFBt9Q0M
	 qeXhJcOekae7r/Gx5fINBlQYPrNqhztXQjRP8BKk7Pvql2qOiJ1N+YS4Zr2aVOWTtJ
	 t5VDqSF/gmUoePDk3dPe4beijfodaRgzLBL6Ye+VuqsYNs7Mu8Dk7Im9j55jhQjpNd
	 Qm0Sfz2vNtmzru4AVGDyTczDGLirCt9KHYkbgXRLrHnoV3LKsNTxTQ9OQ6ELhMMlER
	 YNE4RRdvr1QO+sr6V+Qbw9OYvuQvbEgqJOnOELz+l2ndMFE5PXrscgAljF2mlIGlx1
	 k6hOIn2BeIpfQ==
Message-ID: <sashiko-outbox-268925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] dt-bindings: usb: document the Seca DWC3 and the
 Type-C PD controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
References: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 15:48:30 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-seca-usb-v=
1-0-f96855d06256@oss.qualcomm.com

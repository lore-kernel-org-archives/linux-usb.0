Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913564;
	b=h0f+ECDp4J0PjoILR08AXms+z/KTxhvLkV6cteskQiwEQxyo37/374pJHt/z2GhwgTS5
	 kXw5Fdi7yPi5aRFNfjJHTvl71WY8dffzuYrHALissoZEVFDpm4CVd2or1xxELlxcXWQLS
	 iyrF62xrDSO25I2ofT8dnJHCyaKsIIWHtWvbvkQFpseMulhrYQZkyuKUlBLR1e5wN5SC+
	 lpS9uhelDI7TzUjbNmUjb4tdkIP39WQsyMaGAC6gGN5QmVrSPYtX09pTAZEgr4oyqp+gq
	 h02y8GSRmY2AlIioNNNwUiGuGIkjVX2cc5e9akygq1m8z46t1uXwEkUMKDIs3SwfaRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RjCn8Zs0WIaYSj8Mlw7QZdZRrsl4WiYyCEYD3Jmk8Is=;
	b=2UcF0VYmqrNnaRA81I5j6xwqDIUgsmxcbmys2FmsezRFXLm52RS94TYVPbTtgRAveMDq
	 eHMFfU45XICwlnlkGWmD61ke1YhrGUnJeHYYvZ6/jAo8QD84GWtombUTw1NcynlEkSS23
	 +Yepr6v9X116aq5aDEbn1oc+w9IBsHAo48Zs3gV3Ib/FHEbfRgeDq17gz6RJjQrMYyiKf
	 adTJLMnNxrp7IFnWhMCLV4cp5SyGjnlyVXvvRNXeRF7S2SOeEVBJScf2+T0AzBunFkMWc
	 D0eBv4Ev/Ny9n9rv2+Z66LtYXyg4FOnZDLm3y0f1JzeuLGWuv4pkuyqVRO3mlkl6tyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeSg+ekm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2759A606A69A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 04:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeSg+ekm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B371F000DA;
	Tue, 22 Dec 2026 04:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797913564;
	bh=RjCn8Zs0WIaYSj8Mlw7QZdZRrsl4WiYyCEYD3Jmk8Is=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YeSg+ekmwwV+hmij0jo8wLByS8fT6AGfci/xWfh2msS7X/QruzMM/Zl9FucbbK8H0
	 ZvCIoeTFwnLdeVpD93PC17FvXjtrmE5CuzghK5vZdYen052ZiNdoZr/UR4Sa3Y+qEp
	 pRpnmty95mWj/78u9LVwuqAGRXnyPAldwl4MLSAmcSi4B9eTAjlh4VhFX5INRb6sLa
	 tkSP3Ck8b2Zc+ZwSdWJyuFG9XegMaFKbmKPdM3IPkrQyAqSBfQcT7/Ja0CckDkcOcL
	 Fh96Vpz0DL2G9rD4EjgvwS4x4mTd+zhRgs4sNLJFx2M1GABErLY5G+eIzsCZLUGVWv
	 tolJvZYVROBNA==
Message-ID: <sashiko-outbox-283762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/21] arm64: dts: qcom: Add initial support for
 Camano and the OnePlus Nord CE 4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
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
Date: Tue, 22 Dec 2026 04:26:03 +0000

Sashiko has finished reviewing this 21-patch series:

- Patches 1-19: no issues found.
- Patch 20 ("arm64: dts: qcom: Add initial Camano dtsi"): 6 potential
  issues (3 High, 1 Medium, 2 Low)
- Patch 21 ("arm64: dts: qcom: Add OnePlus Nord CE 4"): 3 potential
  issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 20 and
21.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-sm7550-soc=
-id-v1-v4-0-69333fbc3230@inferno0230.in

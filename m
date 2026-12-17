Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544415;
	b=mvMNBinMl09p7cAhUJJOZL09aJx3iPdNgY+iexKgmFL9l+A8wf++qidRCiURUT5TCfNX
	 myhk/l0Q4tjxCjM/dMTIQNe15vABly117xyrnh3vB/DP5EEhn3d3AsWULhzkax9KAe5W8
	 mmflNOOqhT9VY0jtTCIDGL8s6leQpcdJRz5/45bQGwW/5mPxr/LGnUDW869n037vk54Cj
	 D3dqtatIynE38nVpvfEjbVvsUljMlzzduEobnD4W79D3VkFbyRNcoxOl9D7ZAOcAuCMFR
	 epbghIPNGBrs8RqB3UpkijNko8ffzxAWT6+wJS/+6sOu2ix4jxituqp9tIahaQGBYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FZ8aO2cQjadIR+3WRfsiHYcLYxzu1DFGma8m+Br9rdQ=;
	b=sIZwQPxMG1W3Z4hYDdmAWy7ru+fTcIvaIouhfA+vo1Y/vx5vxOCMzhqCS70MwLfk+EJw
	 x8THuraHJpFwCwd8cP3/dabUE/gY8uyJdBLmRgvXArrOCoAlufLWc+ZCtxaT98kgrNE3R
	 izd26FGfFFH7iJgp8s4NT7RMkrEINziUNocPa+NAffDSCnHkF1dsuJ0CEBmlOhUOhuZ9k
	 0R/1oIo2pw6GdqvZiFVHH+kdmguN/T2H4ruTJzFPaB3+53yNR5kP2wwgrGCF2WyBjjWzM
	 Bc0p/m8iHVCBTjpNdFPU7VVlEzkzULabdhGnGyvvFJB4IFjTtAO6EY/4jX4uOl5zbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvIkR080;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DAA606A33F
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvIkR080
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55E41F000D9;
	Thu, 17 Dec 2026 21:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544414;
	bh=FZ8aO2cQjadIR+3WRfsiHYcLYxzu1DFGma8m+Br9rdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BvIkR0802D54InCFOHB5g1kpXblq+m7l1xHgNpuhrd/1UCK55xlOZe8MLGaHpqMiK
	 OE1wmWijtgBVtpASbPKQVRCHOOKTdo3uIyfAeFsxwlMjT/FBMfK0FWDykC42LDz6En
	 tXvu9MnzI36ZcYXmtayEBmo8YXaFG8P2BOQfP2rUaks3gLNSOTX2Zfi54ix31XjLEX
	 OjeGfg+h29DBrYC6seG7fA//kajST6iwipQo4vBMUWoPjp2uvwjOkQvOJv3PuxLhN9
	 f7Bj1Sk8UO1uqdzkJ/82VZLKJ6btCLocbgpXrBwXrTJveLw3D/l4dVYdEaqpIwgge0
	 Z4tZ6GiFvl+4g==
Message-ID: <sashiko-outbox-276294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] r8152: Add MAC passthrough support for RTL8156
 behind Lenovo hubs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Breitner" <mail@thms.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217-r8152-rtl8156-macpassthru-v1-1-91a888678c7e@thms.de>
References: <20261217-r8152-rtl8156-macpassthru-v1-1-91a888678c7e@thms.de>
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
Date: Thu, 17 Dec 2026 21:53:34 +0000

> From: Thomas Breitner <mail@thms.de>
>=20
> The Lenovo ThinkVision P32UD-40 monitor has a built-in dock with a
> Realtek RTL8156B Ethernet controller (0bda:8156) behind a Lenovo USB
> hub (17ef:10ec). MAC address passthrough does not work with it: the
> port keeps its own MAC address instead of using the laptop's address
> from ACPI (\MACA), even with MAC address passthrough enabled in
> BIOS/UEFI.
>=20
> For Realtek devices behind a Lenovo hub,
> rtl8152_supports_lenovo_macpassthru() currently only matches product ID
> 0x8153. This check was added in commit f01cdcf891a5 ("net: usb: r8152:
> Add in new Devices that are supported for Mac-Passthru").
>=20
> Add product ID 0x8156 to rtl8152_supports_lenovo_macpassthru() to
> [ ... ]
> AI (Claude, Gemini) assisted in locating the missing ID, drafting the
> change and this commit message, and preparing the test build. I
> reviewed the code and commit message and performed all hardware tests.
>=20
> Signed-off-by: Thomas Breitner <mail@thms.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-r8152-rtl8=
156-macpassthru-v1-1-91a888678c7e@thms.de?part=3D1

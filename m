Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874826;
	b=AhIMep2KFbgyPaNfTXhr9vDdPiGozBIo046IluWBQpFcK05X2cHN9g8cUFif2VG061Ry
	 RMUGeZkeLCWV8J2scsBxVPAIG7hNLEAsidvBW4P4itmidC4lEsk+ZU2gVrgBrFJfB0pp+
	 t+8BjVBl4NgZYr/sCRIGQIBcQj9Mh09xwe/MAuJPhtgTzVTKFftFkdPhSpxi9yffCBlGf
	 j4eNiHlyQgYO1ESc+YbXyiURvVl9r+TOo9xMEuMUgyT0f7QPVj95TljsOmTm0kPLMNfTf
	 5mW3uRUD8EPpT3FqljZaYzXDiqNDc9HoBXn4G93DChMTkjJlJQtvgmIOHG35/UKNbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+zA0ceMaVZPO73eolKIr/ugIr1vafwAlLpT8OZuRdsE=;
	b=jxIZsY3UU/0BOmteUwNt4w/dqwBgLZEXboYXeaQK1OID5GEls2IINXMbMNsdgMwWsAT9
	 o8KyDBFVtAMkcRQXCrXi8xqRJ/17ydMEMov4tV5wHKa3FEjt6/XO2XbR6uKUMZDRww/v7
	 4qldM6bY3YBFp6o/IyY99VwOL03zmWffbzg6b+zxEn0t6GVaB9gzqeJJdUTXNCIgkBgGb
	 ejFCHPUNPCmKpNiokNG2jCCzmCWEmJMFmU+/grefMLaI44GkLdHE9/qTXuYCQ+dRbLyHf
	 fTy4sixinCaOlIUuE910hL3P3tFQCJLCUUad6RHCUuai0s2YJJGPfMrbfuvUtbXZJlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btA+QviW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AC460BD2B6
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 17:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btA+QviW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3E61F000DE;
	Mon, 21 Dec 2026 17:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874825;
	bh=+zA0ceMaVZPO73eolKIr/ugIr1vafwAlLpT8OZuRdsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=btA+QviW5NfkseOrNcS10mOJdnil88r8bb+zo58+7iJkzu9e63gl/Zk0S32uhhcZ6
	 jki0cV+1nnQOW5G1O9MaodLSxwDhUdcc8V65jhZ8dccpk4rAOCkptJQvhmBadttuKJ
	 qjdYMbiVUwLkZVIAaIhY6EvAvekWzaiWjLvxyO/Ry1X94L6KBPE/5vY3OwJcVVql4Z
	 g8JzczApuxXrCv8FoMxoEyozBSPBEfh/9gcV9W6LSmT7PNvY8/bj32unzxu6JnWSfQ
	 kEZcIyyGWaBSNw1CL8NvW1bFhvGiR7mxUBCfKbXCOzODdqUsYN91fpyTwOxUH5N8wd
	 YzvkChgs2vz4A==
Message-ID: <sashiko-outbox-282159@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] usb: xhci: fix 'num_active_eps'
 accounting on allocation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-125-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-125-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:40:25 +0000

> From: Niklas Neronin <niklas.neronin@linux.intel.com>
>=20
> [ Upstream commit 3149e8b3237f58d4dd440fc64c45c93404c4b064 ]
>=20
> For controllers affected by XHCI_EP_LIMIT_QUIRK, endpoint resources for
> the default control endpoint are accounted before the virtual device is
> allocated.
>=20
> If xhci_alloc_virt_device() fails, the slot is disabled and cleanup is
> handled through the Disable Slot completion path. However, because no
> virtual device is installed in 'xhci->devs', the endpoint accounting
> is never released and 'num_active_eps' remains incremented.
>=20
> As a result, each allocation failure leaks one endpoint from the
> driver's accounting.
>=20
> Fix this by undoing the endpoint reservation when virtual device
> allocation fails.
>=20
> Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
> Link: https://patch.msgid.link/20261105175106.241182-6-mathias.nyman@linu=
x.intel.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-125-sashal@kernel.org?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801994;
	b=xpsHFJANcoOl/rqKQH5HX3lHKBbLa/HjigButX5hmXEflFcE+fcpURA3zlFADHHn2Msr
	 ICTJVjkCuMDq5JywJW64DbyfZNRPTgKcRJqZmpybQH7W1rIIOAVm3VVtP19zxvnKqQ2ov
	 qyw9UEe/EnqnPloyFEmjIqSWd9uXyzQh7qEohZOCY35R0mS+b8UzEftPcBQWrlMTvBdjT
	 cN4XExUVtE4LVm29/vHJZKkAq97KwQPLv5zdxqrRD3OPvf4Iqv6n/6FCl2lTlmSPSGpVb
	 hvrqxaJcP3bsLYyJ91fZoFP/WU15NAz8M8VVcvL8ulo0HjPgEWvTqdXI+tDgmcoMC/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BCGvGelcdQjoQEyd7+oESh/OpJtFvNVEuKLbW2WEXHg=;
	b=DhtDGjxrKgCg1ZrXBdxHYs5KT80yFNYp/v7eAZkqnmUhLDBZe7rUYaLpHG8bQ4z3eYKi
	 sfCFePDz8/ERWLkn29onBav0CFiPxN6ETT7xMn27yzL/G4tiIs6Bfv+9tX6smEJCe9UWb
	 EOndHckkqqYxqcjjHmM8FgfbEH1R1wINWRVFBIyT6PWvl8hYngOa7vAcBpJDn414HOJkT
	 sjpE1c8qvmjWZQhdyzdK0lK/wdaEYmiufqKOx73WkVxhpaoORIBsBKvNRWBcmiTxk3Zdj
	 SrynScML4yrtt5O+8SZqg0/hAbg/LBUSb4wuJw7SWKZ6VsdPSsD11MshD6bp9CKMu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iF21dbbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978C9606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 11:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iF21dbbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159CE1F000CA;
	Fri,  1 Jan 2027 11:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798801994;
	bh=BCGvGelcdQjoQEyd7+oESh/OpJtFvNVEuKLbW2WEXHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iF21dbbvkexY+jLpP39QM12lSFSeMSOBEHP/5lLrqW+EbY0fVWV4SBZvjjS1MOtMv
	 0UD7RQE2j4hz2o+lKdxBKLKcDiTninTlNiaRpZelUqKxJBn/BpRfsbYzz+VPkYzy3S
	 moz6cnQxl7OuQ08nIluBWKLNG5WfbcKjvzvZlweIrm46ov3lRgezmFmeeJt7wcnvBU
	 hNdhL31ROlklNu5Z5i9lvAy/9VicaCzkBgngABk8AUQwEetEVLjq3cwaAPUpYZ0UvS
	 hm4xVmWP1gmTxfsy3rPQe2roHvteky34hCcbdbnF9i5ueLO5oNrCcnT5RXU7vikRgP
	 wyrpA702YTiMw==
Message-ID: <sashiko-outbox-294675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: core: quirks: Add RESET_RESUME quirk for SCUF
 Valor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julien Barbot" <julien.barbot@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101105603.9975-1-julien.barbot@gmail.com>
References: <20270101105603.9975-1-julien.barbot@gmail.com>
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
Date: Fri, 01 Jan 2027 11:13:13 +0000

> The Corsair SCUF Valor Wired Controller (1b1c:3a35) does not respond
> after a system resume. A USB reset makes it work again, so add
> USB_QUIRK_RESET_RESUME.
>=20
> Tested on Fedora 44 (7.3.11) with usbcore.quirks=3D1b1c:3a35:b. Buttons
> and rumble work after resume.
>=20
> An AI assistant (Claude) helped to write this patch. I reviewed it and
> tested the quirk on the hardware.
>=20
> Link: https://lore.kernel.org/r/fc41db3e6f8c500bfb72379fef5e91e0@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Julien Barbot <julien.barbot@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101105603.9975=
-1-julien.barbot@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877017;
	b=ZOWRxz6hTNqeqJK4ao15EEaPlRbar1u/Vj43vPOEqiNml9BLVoK0GD4WVh4qPVeZ6vt/
	 gfT2mNejJrOQA+aNJXELL8CyoPpkjQFnzta2DERLR2zX6LkwnytXJYofvvjvZlNKvwJBz
	 BIXlMNQzKwl0Sei02Y7qpUAhtHLombrWJa7Jy/0D5ScUlrQSaEVNpQwcgJG/18I7tZPCa
	 LMd64X63ol6htKH6T69G0f3kzqoRJIaSVFy5b5kEZXTANZyi6cz1AoUoPe6K9+arh12O9
	 ySwcj1AEUoNM4Rv6z0kz8n513rTTXg+Z8FiQtWURO5XM6gC10YodS3uMSKk0J774cng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ppXnB4ORYtOpdYJK7Fq5rFnrAPNBXpA+sbUk86DVrt4=;
	b=bqqlOAeYW9Za9hqGfgSjLD5ikcSkGPuLLsuvVF4ODTbdjXUBDhFjalO036EiYomIyo0G
	 uwpeOd5BwO6hrmVKrlHTDI2IXQ9Lr3wkzspll/EqxWfZY41wDSE43SPFXrcWGRJWFViW+
	 KIKpaktA+qYZcmKsd4duaZYdNnu3NRNuka+KxWGLWuWltfvj2+RSJij3U0OkLWZrmips0
	 NUZOyiyBjwVq1VEeLkmH77ZIVuPgVy7uUzGcC244mHYFoYyT5crlpAwNUXiv6uFSW+C6M
	 +JGxrU6mGpM56EKtD+01Ers8skLZAVB90uyUAlzRQNDGzbF7gFpvBEiQM1M2ykUbVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aCgRRTt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA4606A68F
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCgRRTt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F881F000E8;
	Mon, 21 Dec 2026 18:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877017;
	bh=ppXnB4ORYtOpdYJK7Fq5rFnrAPNBXpA+sbUk86DVrt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCgRRTt/uikgmBAqBdq+i6WN0C+G/PpaMcCMNdNu1GpqABMJBFA+xxvv3l1ZTfHMU
	 Icff20yjWBWBV8f3B3lPRI5ztigNb0yezyN98EPs+tLHNBw0WkiDqShZ62SWKjoTDJ
	 +qlI4umuiCaJDl/zpDVS2qcACn2QN1C6nc7JD4M9Utz3Wrej1cdceMeVHeVMpVCmV2
	 0UZ+yZKEf+LguYpnQPa9pKuUq9LYZMckeqyGqBpfljUB7/LFgmeTc9TLhkwnEdsDY1
	 BwjgC1Qlv5qOK+fqntXQhuZMs6c4xGofzQCPYp1xkcanp7VCnPyRyJxJbdly1MiHwF
	 KIyBItaBNky8A==
Message-ID: <sashiko-outbox-282355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] xhci: Fix reporting incorrect supported
 speeds in roothub BOS descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-367-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-367-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:16:56 +0000

> From: Mathias Nyman <mathias.nyman@linux.intel.com>
>=20
> [ Upstream commit 1894b7bc3024accc95adc83cd07df576ddecd391 ]
>=20
> xhci driver can show incorrect supported speeds for roothub ports if the
> xHC controller lists several port protocol capabilities with the same
> revision but with different supported speeds.
>=20
> AMD xHCI 1022:149c lists several port protocol capabilities with the
> same USB 3.1 revision. Some of these capabilities report that a set of
> ports only support 5Gbps, while other capabilities report their ports
> support both 5Gbps and 10Gbps.
>=20
> xhci_create_usb3x_bos_desc() builds the root hub SSP capability from one
> port capability only: the first one with the highest revision, ending up
> [ ... ]
> Tested-by: Anton Bulakh <him@necauq.ua>
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
> Link: https://patch.msgid.link/20261127121755.281420-5-mathias.nyman@linu=
x.intel.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-367-sashal@kernel.org?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191877;
	b=5njGbGjTdgKbA4qsMcqRTnIcKFur5UJrXEeHKeXq2OFDjuilJmn6uCW5Z8GxmeCBUjJX
	 2xLRBwMTnVEbS3ETCbWEk2hzs/Psc187hI7+JQzXPUBCVPFQQZ/+uv1kJw1PP/8HeyYWa
	 banRxvjlIUr1y/sm0pfWohufpSWoAiM4XfYs0H31MlFv5qFQgv/oGrnYM2HsP+FtmGq5T
	 tY4u2XdLN51aifuHGrCuVmGCnAhbOTkDtOgoo8ylEYRPiNo0+Sni35upmLedDObWwQeyC
	 sizSpvSgE500sSOorUtWVtwK/aDuWM79YjlKvc79iN6oOqCt4cy7vkVAzcCwCsYC0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hhtXsbpJzdT6cJBgjjhfJAdsmUMiDuLdEJqKOAjoKfc=;
	b=bmM9GwNc/pPAEqXwc+lkcA6/4kCckWZH89g/K5gSPQFWdpnSqCGiqj0mfk510o5q7yWH
	 nvvyQJGopZ4F5ciIc50CeXZdY0jvTStXyMcnn8IOpC9yeeSDciNyH2xcoRvzJ2HtV13Ea
	 p7Ns6xVVUPlOtnZgmeQIC4HkxTHvNMqAk4Luc3TW1sssiJlAG1aaXCIcSjXcLTXMcl4Eu
	 DGwqjDfxZOgG6IRxkfXw3XDo1Ok2e1HBFOu7jj3WVszJYwmMw+Eu0puHLX84UZ46meNMg
	 l54JRwc3/Z6Fptw076fvrWLHC5ikmVjwpjO1k8WLwZDTAf+O+LQNW7pytb7qARQzyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpxMascA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2708606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 06:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpxMascA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520661F000C1;
	Wed,  2 Dec 2026 06:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796191876;
	bh=hhtXsbpJzdT6cJBgjjhfJAdsmUMiDuLdEJqKOAjoKfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpxMascAESZCFMOOMq14Rj9pgrfX7ye97kB4c/pfUEfN0D8MlqgYsDIerDLnAC1J8
	 D+cMmBBUa7hvHnjVVg6xHWXJ0Ra/yexiNxXWS963xq9fz0yyc4BByCFcVC8lNijiAD
	 Lj5MU0W5aOWmjZ9F8mLoBZmZFE/Xskrr5UBjRgFWipL0dhA7t/gQFH9xgaZHb7oRqA
	 6cTPihqBxHczHjTql+YO5RiTodoZejMAHRMjtWhvTLXtwdQTHWARaUUrXLO7qVlFdo
	 h3P567sSXAf9LtDu2n6Sg4uxyp9D69VdM1iATIrcDtVMxAgM2k3IdKyvVmmkueMJcH
	 4sd553pKLhLCw==
Message-ID: <sashiko-outbox-244936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] usbnet: don't lose rx mode updates that arrive
 during set_rx_mode()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahdi Yari" <m.yary16@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261202060513.660741-1-m.yary16@gmail.com>
References: <20261202060513.660741-1-m.yary16@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 06:11:15 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> usbnet_deferred_kevent() tests EVENT_SET_RX_MODE, calls the
> minidriver's set_rx_mode() and only then clears the bit. set_rx_mode()
> may sleep in a control transfer. If the rx mode changes meanwhile,
> usbnet_set_rx_mode() sets the bit and requeues the kevent, but the
> trailing clear_bit() wipes that request, so the rerun finds the bit
> clear and the new filter is never sent.
>=20
> This was observed on a machine in real use: an OpenWrt router whose LAN
> port, an ASIX AX88179A (0b95:1790) on cdc_ncm, is bridged with a WiFi
> AP. After boot or a USB replug, WiFi clients could not reach hosts
> behind the USB port. The bridge enables allmulti and promisc while the
> first SET_ETHERNET_PACKET_FILTER is in flight, and usbmon shows that
> request as the only one, without promisc:
>=20
>   S Co:1:009:0 s 21 43 000e 0000 0000 0
> [ ... ]
> allmodconfig and allyesconfig without new warnings.
>=20
> Fixes: 1efed2d06c70 ("usbnet: add a callback for set_rx_mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahdi Yari <m.yary16@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202060513.6607=
41-1-m.yary16@gmail.com?part=3D1

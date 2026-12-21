Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882133;
	b=B1ifH5Il8psbfh0IPB1n9OVyyT507txeRqz+ZoSjoprN+CsVE59WKsbK6X0bMX8DiwLs
	 pNoF64sGYaeL2Na5RvqVSQazthRmRCmB3EA3U91FyqtzFnI6hk/1vFzzbmmZLIpLZ+orq
	 TJV4BsnM/leJcafokNikBb9VVNac2/9wVGV9XLGillD7PcOBpdCWHhe/DXjj6mofv7tzJ
	 K+b3lSpdtja7vqpHl7IviK+gwhkqHe7c4cvgePe+Stur6eSm3WA1Sq5npI7BU9ZbEPMip
	 7GdmhkgV/bRKUECwE3aL+sAoPv4LbfZ8U8zorZXePSOcY/cZwO+9FbVaCRb/SWFdtfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WyJ6g4r5HP7xFoF5bJCk6eYxtIvo1NoQPMbAy4lIqbo=;
	b=WC+iv+eHllrJbCYn3/8NmjeAYpdc420PVlkyMzXB2oEyKYZF3Sjpok6/SKz7/xObskmE
	 GXCDAHvGOcRfQSwv5dLjYu+AIiHiyH+ZNJBtHAyh9vDa27VWarriGht4XRi+9uhXX0Oi2
	 MSBUeFSI1f1IKRUCdIeDUME1yrQd8D3876H5pyye0B+FqwXjcwV1cbT1wZnmcQvXwEMqV
	 VkF1XooSxaB0gF1/02rAAclA5VM3Mf1R7zBr8hE4kbPvVohnOTfjFkb0PdTsewP2bp9ow
	 h0ACIMyOQP6lhru87XgKBq+zOl0hmH197kdX+voxTPZ4wAMl6chqi+cV2QP44AeTRrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYlm0tWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE24606A336
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYlm0tWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5851F000DA;
	Mon, 21 Dec 2026 19:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882133;
	bh=WyJ6g4r5HP7xFoF5bJCk6eYxtIvo1NoQPMbAy4lIqbo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DYlm0tWDQH4P/Eh1EnrR3w+kAAeO/IFC5kB/tzRS36Qw1BzneXBxuR0oHeLEUUFTv
	 FKv6u1V6qQjGjcMD0kiA05nAwlMDLAGtPuNQ3PtFDDXKJLH+4tgtmdlc+Wjf0d/vrl
	 jl58DUeeIMr522roAtwN18NvdTlUSfa/SjGFWcQInLQgSXAQuC+33mc3QwUJkAERKe
	 txemGCIbA0pz5wLXL9DVHupxKbP6wCSyZoLrKN4Ac7ShUUOA7bcftVpe4aoAtA5FNt
	 uhtjOF315E43IDG65c8Z3LGhWn0qatqGXGGusq1z3oWTubVzMpNSP4KSQaDj9jkCoj
	 L/eGiWGhbDUcg==
Message-ID: <sashiko-outbox-282982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] usb: typec: mux: ps883x: add a delay
 after writing config regs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1014-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1014-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:42:12 +0000

> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>=20
> [ Upstream commit d9eadbba6663a5361699310959422a85e128e416 ]
>=20
> The connection-status registers need time to propagate through the
> analog front-end (PLLs, lane training) after they are written. A 30 ms
> delay after ps883x_configure() brings DisplayPort Alt Mode hotplug on
> the Lenovo 40B0 to a reliable success rate.
>=20
> Tested with T14s G6 and IdeaCentre Mini with the 40B0 dock on the HDMI
> port with a Type-C host cable. Qualcomm firmware that programs this
> retimer from an MCU uses a similar post-config delay.
>=20
> Assisted-by: Grok(xAI):4.6
> Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> Link: https://patch.msgid.link/20260922-ps883x-disable-usb4-v5-2-02c04149=
78e6@oldschoolsolutions.biz
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1014-sashal@kernel.org?part=3D1

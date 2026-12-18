Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606335;
	b=5Dx5hR0KWxESkGW3wOpDlav5/4ifdfCrrpfOWNDkl/iEubn45wy49xzrGq2dmQfH6LSp
	 2XpBVxBDen9nYntGXLDuean4QRgspqbjRQD6OQ+0SBlyrF4Rqnc96iGYgxcVGS84Bu+jp
	 uA2PXrmJ4ABzPoX6VFjpVZ9V2NoDIJZm5UVt+4XFD9H9mCreMoeZnHeeQDO0/uX5QRTya
	 OW8shdopDMt8VnyvzBRaDsTKHFXA4TuQckSUMIV+XOhtKTDubTVYhMSl05zH8J74C7zeW
	 gre6GqwzFm5qYVcWHEnLfPYIs3Nh7SDmoa1k1bxpsUrqv/Ew33mHgWjKdOubfGOmGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Bz2G7e0zz2+ZcBLmm6ZwM4EeNWNA9lPQBb5EN8cP2U=;
	b=SSMUOsnUN0f+sTvVZEAVJedkrRMC+gVIVxwsPZfnbyGMgyXgQfkMwMEKz6Mu3qlH+jCO
	 3stxHQob5o0bOJ0ZUJk9KFqkJxOC5//Ev/Q5zLgZCL5DHq/BBC661CogyMDMtxJhslGWm
	 p9GaFL72ZdcGlfPcSweDgN3bxNn2FdeG9cb5T8f7vz3+7T5wWdWypJ6oikk5T5G8gbYtZ
	 nXBQvi+JCECQjQLx3OD1TyI3A3znBBOhF4BtRl3o241h4GCsLmbnoPYSrSf/3mBJ4/M/e
	 bwCTXYJIaBdCfOQIxO1vwg5Dhv6wCIBnMr65X2GnBCW2OM2zvq5A3eHekBSeJQYdMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDIqNsbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407AD606A333
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 15:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDIqNsbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF881F000DD;
	Fri, 18 Dec 2026 15:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606335;
	bh=/Bz2G7e0zz2+ZcBLmm6ZwM4EeNWNA9lPQBb5EN8cP2U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QDIqNsbrHOkgUyjASM5LWeoW0j5GwZXQ6pD0OtqgUJ6A6pxljn4UB5CQAvj37+YQ0
	 2w6bu3ehVYsvQ+3V7UVpxxqzPmfffuHcerfbn1DIM4Q6yIPucb1tiFDt5/bq7qql4H
	 Nd8CeS1x2nQhJQm/BI4gmjcw+lcIn6aGAVeooigFPColO0Crg4qopW2kLq6FTSNN1q
	 tvZ3BMC3xjWJwpLvDO+YdFRVbd0WBUqgiR85sFgS1UE1zvcMLL0C/PhNDL3g8bA0O3
	 6+lhy/gkHO5n1RJGhx53lMVM6FCbDteIr7pcULAZ3NB4k1GIEvzNOyJUwS2+CgRH3s
	 dMJkEvBhcu4Vg==
Message-ID: <sashiko-outbox-277982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] xhci: sideband: support xHC controlled audio
 sideband
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
References: <20261218142122.512612-1-mathias.nyman@linux.intel.com>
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
Date: Fri, 18 Dec 2026 15:05:34 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-3 and 6: no issues found.
- Patch 4 ("xhci: sideband: reserve and track sideband endpoint..."): 2
  potential issues (2 Low)
- Patch 5 ("xhci: sideband: support xHC controlled audio sideban..."): 2
  potential issues (2 Medium)
- Patch 7 ("xhci: sideband: add xhci_sideband_start_endpoint()"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 4, 5, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142122.5126=
12-1-mathias.nyman@linux.intel.com

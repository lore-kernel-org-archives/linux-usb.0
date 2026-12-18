Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579248;
	b=aLtuhT2IGhf3X3AZq62Ar66ToTsCRluvdYG/yaP2hMtzxvDMP6kwCT0MjCItfmMq45W5
	 M/gwZV7vtGwQZ9wM6tJC1XjAhd1xHkJd91Fri9vpa1B5QtwqZNT3FDgZcAVXThbarNK59
	 7vlBQlHcpbWIQp7TvsclHUG4aWwKhXXsYRRblA1lLRK4YzydB27QsKEjiH5HPbCDmgWzA
	 JOYATC+7qKQKXworAB2vQGUe74e0JVI//zzUh3rkh5gD9+RYOVgJBFFCC6qeZ5X959K82
	 NiWAW8iiC9YUuZxZhoPkwCKE8R9gqN9VSqey5BNW7wUfUK8kXKXiY8ChV24HxVsUI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HpbzYR2NeDprv0e3d+57D+RodhsVdgHrGXVxtzYeOQ8=;
	b=of6VtiLCVy3aMHRbWzK5yytLMIeKfLzXly80FN8KqOWnOokB/HRFxdr0wWPuwGCoZ/PC
	 xN2706Y2YDeGYAIMYHoQKI77MqWcr6OjRiN2ZxP9dn4V+BdLsyV+yPMvJ5xTNX5it2ixk
	 2QmAgRXL/3kTmjSbSKrpzAAHezan3ln8/OUJ6rIVDORAMzuB/rsZbRkIgHUz8soIPP0T6
	 N9qRiSF2AatvA1mge03sYMVJQU+Uq7zyUZuQTvgy4Iz7l0T7dEbIZJwINc8Xzj5rFEnVJ
	 efTHrXztHD7wBVgV9q6ciAqjq9Ui5RIFJ9bXe7FhZ0gXahZzpTDrCndZB04ieSRQVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLAov3Xc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277FC606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLAov3Xc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E683D1F000D9;
	Fri, 18 Dec 2026 07:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579248;
	bh=HpbzYR2NeDprv0e3d+57D+RodhsVdgHrGXVxtzYeOQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hLAov3Xc+gg09X3nXOWmt1viigzttZCNAVHPVYPc/Vjh//AJJg+LWI/9W5l9jY9s0
	 VKfRo0m/pF9uKyfQm7NrpiimFiL1pQwUivQAcr+B9H4Le5XQcTuEzZ1AvnhPVoCufT
	 ivkwERupKj93EP6ckowMWVzXQ/PV2ZaVL6H8hS4boz4JJHUK1WLS2MBt5jKIej7cF0
	 nwpiyi70myo0I8nJW2m7fYNeX/0l1lStzwxGiJlCZiiTNiP4RQRJmbNVajAH38t9vu
	 CEV0AxBktVggaCsfwDsjd3oq7e/cNNd9mb1ldzZzlfUTYPErsTJKpWgvPiGex2K+Tq
	 n528jRQdr+yZA==
Message-ID: <sashiko-outbox-276919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_ncm: dump ntb_ptr offset and bytes on
 bad NTH signature
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218072730.3477404-1-william@wkennington.com>
References: <20261218072730.3477404-1-william@wkennington.com>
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
Date: Fri, 18 Dec 2026 07:34:07 +0000

> When ncm_unwrap_ntb() rejects an NTH signature at parse_ntb, it logs only
> skb->len (with %d instead of %u for unsigned int) and dumps a fixed 32
> bytes starting at skb->data.
>=20
> This has two issues. First, parse_ntb only checks that to_process is at
> least opts->nth_size (sizeof(struct usb_cdc_ncm_nth16) is 12 bytes), so a
> short frame with an invalid NTH16 signature dumps bytes past skb->tail.
> Second, after looping back to parse_ntb for a trailing NTB, dumping from
> skb->data logs the valid first header instead of the failing bytes at
> ntb_ptr and omits where parsing stopped.
>=20
> Print skb->len with %u along with the offset (ntb_ptr - skb->data) and
> remaining length (to_process), and dump from ntb_ptr bounded by
> min(to_process, 32). The check immediately above guarantees that
> to_process is positive.
>=20
> Fixes: 9f6ce4240a2b ("usb: gadget: f_ncm.c added")
> Fixes: 427694cfaafa ("usb: gadget: ncm: Handle decoding of multiple NTB's=
 in unwrap call")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072730.3477=
404-1-william@wkennington.com?part=3D1

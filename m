Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153349;
	b=b4mqOF3Uhr0KDZMgfMSXl9lSoC31BdrwFrxTq/iXVHnHxlTa4maArA0HD+zagbRRTfXc
	 Ibi+P3HY6frXPGVpI0N2lTdYvwSmsZ4BmfK4UTzXd9Uy8WLG4WSM3QjtOC31Wqe8+wJ5x
	 ztbfs8IJhtrg8ttosVj7KM2t0b2Fl/DKnodKJbWNWvHeGcAHdzUtLRXl2/M2F07fwOkfG
	 enjX2faaFH0c6t8KZZ5KouZPhO6QWZnT5Kaed64ISMLIutZ6SsDk1yOvmwgXilG4U6cqe
	 Qnm1o4mf8g+S5+HkPOa42S36y7XPTsZu28dEeoRKpflTvjb8AY01gCLMI0FXSEDI5JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nfKGZ6oBXA2EefMZ3TNeT76BwrBedV760jTjF7OTKr8=;
	b=sQE4oxWnIgXoXHPvNN/KSm4OoCVaOQnrBW7JJqZcS7YdeMjUJm36MX0ytY63TPC0iBPV
	 uvm16lFnxXHBk7cV+I2A4ZbNF3mnooRTR2BdgYO2YPLB/XNEAsO2iKtJaIHFR6K5hbT53
	 lz92mBT46jUe1bzds5i4TlJSJSU4c9o4oLmqWIVwpSq9LL4qcdMdi4GSRLXD9z0wnQJOr
	 tDpDyh5gthoA4IVcwyUds3x9cfu2HzCGC6Fdicv87VWXvhiNxAEKu18VygtK3PA42+73z
	 BdN2OfqgfFCtktyAek3Dc6v3KicykNNQzOjc9NFvJeXQDV8OmXJpvCq1bq8jMRCQfdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Odae+vjQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53637606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 09:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Odae+vjQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A101F00936;
	Sun, 13 Dec 2026 09:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153349;
	bh=nfKGZ6oBXA2EefMZ3TNeT76BwrBedV760jTjF7OTKr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Odae+vjQ1jVNZ1ZfxygOuZ/N44ym53b1WknDkFY126uAVv/utkN7KzIzgrK3MVG/C
	 XLjcMbcCsd+uzKodvDF+LEuuN7o7MFdQ3vzGDOx6h1l8BX+hHq+g4lxGq0WEwCxc7l
	 bgymlh5FI/j+QGqFe9pj1ANjS6/U0/PcLhRss/b96J4rJqbHpRN83DS4xU5QRBZwJ5
	 uM8z7VR8puYbieXt8HBnHFzaNd4YeMK3UMQlgzYEgpm1/gxj8JTH95DK+utEOdlYNR
	 ecvDbr8RhAMlWJyImIWVHdZ2vmulQgHckTpCbJuDuur1B12pK39O6Kkue0rpfQmaiX
	 RZgxt+ZZtWhfA==
Message-ID: <sashiko-outbox-266522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: xhci: Guard DbC trace events with
 CONFIG_USB_XHCI_DBGCAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Torra Sowmya" <sowmyatorra@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213085721.5520-1-sowmyatorra@gmail.com>
References: <20261211155946.35795-1-sowmyatorra@gmail.com>
 <20261213085721.5520-1-sowmyatorra@gmail.com>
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
Date: Sun, 13 Dec 2026 09:15:48 +0000

> Commit dfba2174dc42 ("usb: xhci: Add DbC support in xHCI driver")
> added seven DbC trace events without configuration guards, although
> their callers are built only when CONFIG_USB_XHCI_DBGCAP is enabled.
> With DbC disabled, these events generate unused code and data.
>=20
> Move the DbC request event class and its four events alongside the
> other three DbC events so all seven share a single
> CONFIG_USB_XHCI_DBGCAP guard.
>=20
> With the tested x86-64 configuration and DbC disabled, size reports
> a reduction of 4663 bytes in xhci-trace.o: 2047 bytes in text and
> 2616 bytes in data.
>=20
> Fixes: dfba2174dc42 ("usb: xhci: Add DbC support in xHCI driver")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213085721.5520=
-1-sowmyatorra@gmail.com?part=3D1

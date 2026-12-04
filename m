Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376860;
	b=uerk5ExscVsRL8IGuTpu3zkRjeO+otDGT78W0EAukCU0FSQ+oIMqk16+Ye+nsAtdNbil
	 aLHNIB+1R+VNPHRqE811NT7gvKxX3fiTUI6yNjhQWnO520IQaicuziQyHmF8LsPdWJ84y
	 6EqT4BK6on32bA25N0/aQPcj7P9MX44tfyiIKNJotZxOs0dQvpmmzD9Pv20cZ8M+nE+1q
	 dYvmbkDk5yAP/uzPYxi51GtvljhrxrYygFMC5gQofkx8kj2HIeqQ04XWIh8e84kFf7K2q
	 FCfr+GKE28gSK4hO1WtuhfKmjWXHpqpSUTz+9KJ1jn5UWpPX3DRkuEsAhjJ/ydw/Erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tniD0uDPP/YZA8ZETG2PX7XsIsQznuGMZXFxj/YzBVQ=;
	b=yQdlDASld0wMGvyNm1LrDZDHPAbZyUnxkJN4vF6ZlhF87hZCX4R8TaeWi3HFpU6vVGKm
	 bU4Pki9t7U1H4JsAlZV8RA9Fo5zAOJw0NVQOeGuqRhF2kAC15HVlvkMLZHagCQ+S7W9uG
	 UW4KOfQt9MClrqaKtyFCgMVv8aWpDTtHNff+bX2nz0yNGbb2nipPubjbOgPLK814BBkih
	 QhidyJXURnFWQlilKwiqslGEbutr0YeSzMgE7z3vVUdcDb0lbNteqSriFZmzDP6WEyyFM
	 eAMvVCLwIZ27ZbHy6q245QGx3vVBCyeOzCVTidOvnxMKynrcxf4OuqT7fKNx6GwAiJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H8vTaj/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F089606A682
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 09:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8vTaj/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59E6F1F00934;
	Fri,  4 Dec 2026 09:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796376860;
	bh=tniD0uDPP/YZA8ZETG2PX7XsIsQznuGMZXFxj/YzBVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H8vTaj/Wf5S5p8UWXvhtxxY4emj3wuIjX0UH/zjEm6usgJo94BPD5HH0+w7/ZlzwY
	 +aF20+APsXt6WgabGN0JCWOCL5g+EsFJVy/jbaKN2KkMZqAPEyn9uuPsDxdZ6CXgPH
	 sXMLA7yjqqeKv83zlMar1loA6swXsRMW3StE3hwGDNiXx+yDocryGzj44uYCryK0iH
	 krhCzy0/h+JY6KzoDlv5rgCec8E9rPJRpTrw4V5zkD+/7UfgTc5prswbWpzxQlPudT
	 t9QSvEF8vSq2ng02j6WSpUJYhhdj3nSUx8MQZQTfsVTzyrZnTCwqRHuuGD6oNRi6eu
	 2fMj3tKSNR0bw==
Message-ID: <sashiko-outbox-249518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: typec: tcpm: Fix out-of-bounds read of the pds
 and pd_list arrays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Tso" <kyletso@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261204092129.3276973-1-kyletso@google.com>
References: <20261204092129.3276973-1-kyletso@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:34:20 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> select_usb_power_delivery_show() iterates through port->pds (via the
> pd_get() callback) and tcpm_find_pd_data() iterates through
> port->pd_list until they find a NULL entry. However, tcpm_fw_get_caps()
> allocates only port->pd_count entries for each array, and
> tcpm_port_register_pd() fills all of them. Without a NULL terminator,
> both loops read and dereference one entry past the end:
>=20
>   Unable to handle kernel paging request at virtual address
>   adacafaea9a8ac1a
>   Internal error: Oops: 0000000096000004 [#1] PREEMPT SMP
>   pc : select_usb_power_delivery_show+0xa4/0x110
>   lr : select_usb_power_delivery_show+0x90/0x110
>   Call trace:
>    select_usb_power_delivery_show+0xa4/0x110
>    dev_attr_show+0x38/0x74
> [ ... ]
> Fixes: cd099cde4ed2 ("usb: typec: tcpm: Support multiple capabilities")
> Cc: stable@vger.kernel.org
> Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
> Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
> Signed-off-by: Kyle Tso <kyletso@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204092129.3276=
973-1-kyletso@google.com?part=3D1

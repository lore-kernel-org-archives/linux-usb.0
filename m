Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749928;
	b=sd00pkkFywUr9kUR1bj7tXzutpQI0Kz3r5SSdWyYcm8avl0ir0yBEtxHkc5tBTAApkGS
	 oGaguszd/UXbE2oJlls5U2HaMoG0KIdiAH2QPwBavqdnOikBm3jQgP34Hh0L+aXI52ppn
	 rvdtcKSuzhViQJRIW7WUrv6z3d/USOGH4ol2Rn3h7rIZJHiUkW+5ChGlNPZeY+QEa+DqW
	 PH4PLINStRgWyt3Y1z/V40zKzLoMm/96xXifIi5NZa73WcObJ9n3Om6ITv1ofpTZZ9Arl
	 BklpONQt1Y5/vR3KjuBsxniV6iYlldGTYIo/FPlsKvqwYwcLy0DSuWsR9kjgHmUBHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ahz+AYeea+Qnszihd+s/OJ/od/dGRb8NcM3flzCPOag=;
	b=jNxuNWqCdGGpdK8sax6xxe+SawobChiUXUFkBHe6m475VVQWfY2sXDrJHqdwbN7DqK1b
	 AQ43hkKzqa0h3Rs8RufbZCJtoh7+EdvQzV/muKZtKFA97vuSLx7VJd0go0/6N1POZtjir
	 AHRB+uW3+dHz25xx98pm2ky5fI+hg5V43k9L+2blU+bsuFJO7rS/nXj08KSheCHgX0omI
	 tUKZXcnC0yyc0AimuufIu2Kn2AkZyqYKaXfNeR06yUBM4hu0/+3SkD//OkZuj5OCGkgFV
	 rHOisn4UER2HGch034ctLDY+jZZWnvDja1cVTAJS33bFm0ZIC/3U/UE8yR/FVGQGK4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEwTxgcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF663606A333
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 17:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEwTxgcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8FD91F0092B;
	Tue,  8 Dec 2026 17:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749927;
	bh=Ahz+AYeea+Qnszihd+s/OJ/od/dGRb8NcM3flzCPOag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LEwTxgcD/sitMZN+RrFxFdxgn8XcrekTJ3R2dFcWGWudcv9/Ct5Am4fUhEC7tQ3hx
	 iEjdIEqxGtGTUuKJIgDQtjkM9iWzWD3zL8k9MZWj9l6UXSfwo694sp3IIFUJLKWNVQ
	 Epd7XqAyBArCdnOfJrS+QsYCYT5OL8uU4V9qu+Tr2TcReD/VGH+ZniizVe7UfPEJ1d
	 osQFw6CId9gBwD3mNk7ASNMk1P0rJ1JF7aM7yheRe17MWkBD2Qm72yHCUgPCqFZE7t
	 2Lt4PS0ceJM6V+h5hoLr9VXZ3TQun6zunadBOZCM9BuSGC4VLgO4KqB24HsCP/TTkC
	 fG/zPF8l0shKg==
Message-ID: <sashiko-outbox-257148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] USB: sisusbvga: avoid prolonged initialization
 on failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Yaduvanshi" <ayush37735@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
 <20261208165550.446651-1-ayush37735@gmail.com>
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
Date: Tue, 08 Dec 2026 17:12:07 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("USB: sisusbvga: fail probe on early init error and d..."): 4
  potential issues (2 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208165550.4466=
51-1-ayush37735@gmail.com

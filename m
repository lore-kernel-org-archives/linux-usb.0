Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843735;
	b=Jhxiq+w95kNfsxKKSIqC/6TFQ8kG1Tv0/0y/FLzmbae9dgdNzKPco/DCc/varLxPX1RA
	 4EauU5Qq4b73cVIepacRJ8JCUDoQHzi3yM2STGJ1uUm9YUBHKLmV7If5yHtsRp45ThlF/
	 8C+UdJ92Axf3dbTG0GZnP10gsZy8fnUpWZnMDHwndBTsXYBOvZxHLSoxLiWscASEaQm4W
	 4Sx9TFSdzAhR8Y5P5OPIhszWWV5+aDnVi4zOk2wnzrwxVTr2IN8sFPDNkn1+Fw+nDsMcQ
	 +tcv6994QjHv7ZXC95w+uwBpXtDrn8XhpYXnhYVIp19b9ML1YIxIE5pnU+D06h99BWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2n7+fgjB+4KDrQvALQGvyATzePIldPkoOYiD547bxyk=;
	b=4gXB4i4VvRf+BsP72t6HVZa6XwvJ0zDoPQzDUdM57Dj/0pt1bXMd2OvJveE3KyJz0wmw
	 XyM410UuyPpE6uEDtUEmeUcJYv2PrKzLtzWZOO0L6t+1xOb6VwrIR7qgopSkB7O0s3BNC
	 XYgrSSPw+U8+c3fvjGdhtwNOclMuLxAzFSJAqvTAY+ubdS89qmSU+mIJkdanfXFCF/y4S
	 N3S9Wg4Oh+2fdlcLcrVYGzgCWav86t/ZRj5mHMKo0qsxMLlt+6psxYGIcGV0C7vJ8Tti5
	 LdHSqPaB5PWlQlYdHmPpQ2VnjQ1tIKe7RVBmiBUUepwyTf4nzuYcidAvJSWdYyOo1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACadvJ7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE87606A337
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACadvJ7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BFFD1F000DA;
	Mon, 21 Dec 2026 09:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843735;
	bh=2n7+fgjB+4KDrQvALQGvyATzePIldPkoOYiD547bxyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ACadvJ7Zu81UmjtTytP5VRSH17vztC17HtRqHjLM4aCLi1jZtaD/2b6uevve3TCu1
	 bssYI95Lw7kl9pXAscR9ALc2YLJeK/48XRdwu83M0kxpfdH8TZI9Z7sqvyCyKF0wWY
	 FRkPpdEPFdtB/4GHY8nj/GAsB+92AQl/c+tenmyz6xdbwHKnfCVTlLRyALzXN7WjmM
	 dLDpaETpRZ5wG95SeJAB7r3sAZF0eKdAnXTKFuzVu7x7Kd6g1WkHzTmEUyF0xDuB26
	 /LF06BEVqajwqyr/BMnMpUHWc1v3PBoqEIH7988XzzMBIDLWdqJIjLpf5uB2L7N+Fv
	 N7KKOV3OYG0TQ==
Message-ID: <sashiko-outbox-281301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] thunderbolt: DisplayPort and PCIe tunnel setup
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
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
Date: Mon, 21 Dec 2026 09:02:14 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, 5, and 6: no issues found.
- Patch 3 ("thunderbolt: Do not complete DPRX work while the dom..."): 2
  potential issues (2 Medium)
- Patch 4 ("thunderbolt: Defer DP tunnel creation while DPRX is..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-tb-dp-pcie=
-v4-0-Basavaraj.Natikar@amd.com

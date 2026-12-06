Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522004;
	b=FQAtaoBpYKO6HIlIFilVwJ2vyoDVpn4rWHSBAmz1wvi6+0gi9KSd+RGAwKwwoIXFkmIp
	 UmHi9zEZEBOZ0bpdW7qJNDHhA96cCxTs9Ovac2vCSJfRgnD72U4gcu37Ll4/2O5Ejngvd
	 IQw0BWao/ePan1lbLIwEEnBsq1V5dYte0xXsw2h4iwHuhNBdO4UplQ4qkGWgIn5LuoMii
	 h0c/6ckekUCAyufF/JSYPNvZtuo3vt7w4HJ9mxprJfEe/ZyYkkyRb66c5uyap6hGpqnNB
	 41pzShVoNg9YB8pjUmXbr7vpRC9CttDLdQT2MIAx6yXdjnXbKSG0qa52EIxt8VRAhsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4bp3buIUmJwnPrpB6vNCnr/xogv+DfmO8IJ1/ky/H/c=;
	b=0RM+P0z0f5aCGbgj0bZ7AcbGe0DzgUEPXWXWiHYJ7I0E6WK4tKN/fBcyVgUW0JYSwkX+
	 8UMeGm+UmNDE7/dnASsDOU38EAD1musNR87GUEVJ4/FxP8R9S2i+H155TKSRk2aEWOQ2l
	 tc3Q7y8ZU55j2BLXlx6OC/EyZ70nm1VmrU6ATzgF4vQWRjvjHVYnra1186QGOPv0zUWE2
	 XAdzceIFR7xBRgckAOkeY38jOkjSR2ed7Ope8I8Yi4JB7tnaKWvOlbV68ZCIMSl49OmJi
	 Q0NpCGDpYEY+YeR9UeUH9qQlIz0dGDQowjDciJkOeenQuSH6a4ALB1VlO7brBgGGgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXqGBx9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4290606A321
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 01:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXqGBx9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FD51F0092B;
	Sun,  6 Dec 2026 01:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796522004;
	bh=4bp3buIUmJwnPrpB6vNCnr/xogv+DfmO8IJ1/ky/H/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kXqGBx9+/a4phNfFhN3UeXpCO6QLoSIEk64saW1aRynq1cI8VtK8AJX3iej/OIyxL
	 2l0Orxa4hxoyswxor4A9AXzWusEpn2XXB76NksIwS/wBvrK25C3GA4HfCLa1YsnG9z
	 fZo5szSq71ivldmE6+2XlDtsLAelss7n9e+PDfHxhpe5xk471gYJCBCGHM1YidTg2F
	 FAv8xpf1jVqcnug1Pzz5DG2pc2Qf1aeNwGj81jfeWbKUiNo9oRXHdGltMZLBR8zxkq
	 0ZTnTpZE431M+CdSqDHnJONBSSSr336ROn1ZF8YXugF4HsVOEnKeW+V43/oTwbd+WL
	 CxpO6ORHI+I7w==
Message-ID: <sashiko-outbox-252042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdnsp: Fix potential ring leak on stream
 allocation failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Xuechen" <202300460064@mail.sdu.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206014241.3413283-1-202300460064@mail.sdu.edu.cn>
References: <20261206014241.3413283-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:53:23 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> Endpoint initialization allocates the ring before its streams. If stream
> allocation fails, the endpoint remains disabled and its ring is not freed.
>=20
> Free the ring and clear the endpoint context before returning the error.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 3d82904559f4 ("usb: cdnsp: cdns3 Add main part of Cadence USBSSP D=
RD Driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206014241.3413=
283-1-202300460064@mail.sdu.edu.cn?part=3D1

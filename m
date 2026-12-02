Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216896;
	b=tQgl+c2Z4w4jVPnXWZzpbr2SnYUmbRIypynlWuaOMJjXlFrOSCyrN/JZ1PQYZuEE0hsf
	 Xlp8912RMks0wd9jRfd20RknvPKrbSiUliICqhRHGD+TZ2anYrSjt8Fb4bbqcjxdvEwly
	 lOa5LycL0eCSXDSoqLO3iDP8rqVivo0J26zRdG2mCf5tD+vjA2jy18chj1XpqZvYE4+au
	 xv/wMn23RNo7n5tUrVrLSUxvfmspQoIeGe+2B49h0AHhXR7eu1FLqj6L41TZSCSB3SpJ0
	 eEn5SgG5uNM9rRrQsJ0CMZ3BNFAj5l4gztowoJn0MOgS1lFtXvcndPQ65aXiW9p1d+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CCd9P7hSGq5/zEs00CP9gSrsbPpXiGQ6Oa+dml63eSQ=;
	b=5SfkS6Y9GcjahdSs7C1xANhCxI550YKn/vFQWFd5hL7vIb7cj1FiemNfjFuvGcVNo680
	 X88j6rZyNY8/eDamLQebnk5KQVBlBKyg49prE2mOPM5emwRh+jNlPocpy3QZOsA7S+iAY
	 f4qX8Y2ZNkXFqk/aP8xqlCDl7Wtfz7ZAIAwd9IOvcfctELINVhtQ7Ll4KyVBPpPLI7QgH
	 ryO5GOYYLT/MzbWYFvjHG9W4MR8zu8s5MAQkm2kCTgaPDydNGG84jTfMeSWSdzm6Z/aNF
	 nltrz15YN5ogZYWzLKHkkm9LR9jqzfHrRvJwYEueocFIpOJR73yNdoxP4Xt1tq0xnOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqxrOyIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80553606A33B;
	Wed,  2 Dec 2026 13:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqxrOyIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391E81F00893;
	Wed,  2 Dec 2026 13:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216895;
	bh=CCd9P7hSGq5/zEs00CP9gSrsbPpXiGQ6Oa+dml63eSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UqxrOyIi8Wtf4w9CgnoJvjejAejZ0bWH3hayJxi+SO1/haQACsTR765E+vmGc1HFq
	 kAgPVe1kkxQ0tv0O0x3hLl/Gl2NloDO4qBgKF+TTL4ENZTrf39gcNeUZJjLz1fjKMj
	 EfNGA2s3EBS16mHHKQMQZl0Ey/daAis69Qc7A7CjrGuGL5jui1YfvD/RJTHSYdNXLD
	 OXQR5vfGjzyaLvdq7bUHCA6gCfYPEbgpCk2PoOnXMcayYE0PGhmA8z5pX451/zNzq7
	 7sciAw2qJsS6oa0BgoQpoBtb4dEsxpbXDkFu8Q8t4hRJgCT0rxu8ftMbFZPwi4byGs
	 GFEauH2BJUZig==
Message-ID: <sashiko-outbox-245842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: usb: mtu3: Add support for MT8189 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-mt8189-add-usb-support-v1-1-5749ab20ec84@collabora.com>
References: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
 <20261202-mt8189-add-usb-support-v1-1-5749ab20ec84@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 13:08:14 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: usb: mtu3: enum indented inside description block
  scalar
- [Low] dt-bindings: usb: mtu3: wakeup version 110 description refers to
  IP4 not IP0
--

commit 3a71b356bd3e7dcfca5dcbdb628d6ee96815a1c6
Author: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

dt-bindings: usb: mtu3: Add support for MT8189 SoC

This commit adds the MT8189 SoC compatible string and wakeup glue version
110 to the MediaTek MTU3 device tree binding.

> diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/D=
ocumentation/devicetree/bindings/usb/mediatek,mtu3.yaml
> index bfcf13acede06..69c060566e7fc 100644
> --- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
> +++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml

[ ... ]

> @@ -206,7 +207,8 @@ properties:
>              107 - used by mt8196, IP0, specific 1.07;
>              108 - used by mt8196, IP1, specific 1.08;
>              109 - used by mt8196, IP2, specific 1.09;
> -            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
> +            110 - used by mt8189, IP4, specific 1.10;

[Severity: Low]
Should this description refer to IP0 (or all IPs) rather than IP4?  As
noted in the commit message, only controller 0 is behind MTU3 on MT8189.

> +            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]

[Severity: Low]
Is this enum indented two spaces too far?

At 12 spaces of indentation, YAML parses the enum line as part of the
preceding "description: |" literal block scalar rather than as a sibling
schema keyword at 10 spaces (as shifted in 0cde051e5465 ("dt-bindings:
usb: mtu3: add support mt8196")), so dtschema does not validate the third
cell of mediatek,syscon-wakeup against the allowed values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-mt8189-add=
-usb-support-v1-0-5749ab20ec84@collabora.com?part=3D1

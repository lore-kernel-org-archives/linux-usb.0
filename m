Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305865;
	b=doKRNMYeBBmTYIjt6LHoWCQQWysc3H/6sVSvy5kHvcg8/P02hbdD9Djv/CTtICoNklhJ
	 BZFI7yFZ/Ujz9AFU3uiaeyhOpq5tvCQMf3kCI3uUL/b+fmCoUSwAZ8toTo1icstBQmskN
	 Vz7EYabC1lKZwI9bzWz0DN9ztBYrLSYXYfLIKEBFVprrGa6LSKaW3+G9WUTiVElbwYPWk
	 JiHoFkHDNMPLEj2NMYt+rSfmQYvYk4QpbPVuZ586uc+JdwJ3fJZxwD1oCG1BzOzS+YuvJ
	 kJ1Igt/G0NeRFbjx8Mbr/Ob/qf9tPg+VjARRunFVvJ+ne+eS6rLD2xYndQrshs1uvzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Nyn79/zCgoY3Hr2jAyJlOcyLKXKBN1q9llASoNd5E30=;
	b=bJWkJkrxQ4mSBjR+3tlXdcRwg4ZmYMdbMOb3CgM+KJ7oTNSQDsHnmFSAQu4edlytlICq
	 4CNr9ce9xb5cO70QJWMiRHcFKLoFzLl7Gmama+QNDBhMMkq/QKtGhsnFMNjslslqjkMrs
	 2CgsQCoUzDyAqMYIi4+R+zizDgWT/7jCUfIXI8bHnYIZZ4E63zibHzko+xTxWmERfq91G
	 pCUonuipDxNXAJe/67foPZmzChH4gie40yW7Uo5VQqhFyjjaeknWCYaz4702OE8rqWF30
	 sP6UBW6NpeUTHk9a+X5+owjGBfJ5RT03NEficWDmSe9Zk9RHsI15qGHvAiN+J2btt2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsyOCYle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E43606A322;
	Thu,  3 Dec 2026 13:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsyOCYle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FA51F000C1;
	Thu,  3 Dec 2026 13:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305865;
	bh=Nyn79/zCgoY3Hr2jAyJlOcyLKXKBN1q9llASoNd5E30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsyOCYledZa7KaiosF4XHiD8amn302mX1543T1VFsuYUmBEJqZzLbUckCM+rGyNMZ
	 ZnDbPLQN4L4t28qpnH3rjnlKnyrihvlnXXz/dPQDLOvbgDgRNIZx1c05tD9ssE7uoG
	 yG3P2ogF4Ds++Tzf1tZgrvrFUpKtriehLOt5KPqqMimKwgyWELMXljEIXgK51gRSfb
	 jCL/C61vp65FXzVWqdVPC9jXBzF3LhY3K0C52r8mFlFrns0apnG6SOIp9DJyplTpIB
	 F6UlLtqKh5ldbcERQtkF6iNNzcPZ+mxyY0T8f61Ot9RbvKidB1QfVHfNcGr+NpHNvK
	 Lwx+KNMfh4ZZA==
Message-ID: <sashiko-outbox-247889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: usb: mtu3: Add support for MT8189
 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
 <20261203-mt8189-add-usb-support-v2-1-9021c5fe2acc@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:51:04 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: mtu3: undocumented enum indentation fix in
  MT8189 patch
--

commit c4430ce401a02b2ad755caf496b0cfbe13445c8a
Author: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

dt-bindings: usb: mtu3: Add support for MT8189 SoC

This commit adds the mediatek,mt8189-mtu3 compatible string and wakeup
control version 110 to the MediaTek MTU3 device tree binding.

> diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/D=
ocumentation/devicetree/bindings/usb/mediatek,mtu3.yaml
> index bfcf13acede06..1153819cd8714 100644
> --- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
> +++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml

[ ... ]

> @@ -206,7 +207,8 @@ properties:
>              107 - used by mt8196, IP0, specific 1.07;
>              108 - used by mt8196, IP1, specific 1.08;
>              109 - used by mt8196, IP2, specific 1.09;
> -            enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
> +            110 - used by mt8189, IP0, specific 1.10;
> +          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]

[Severity: Low]
Should the enum indentation fix be split into its own commit or documented
in the commit message?

Unindenting enum moves it out of the description block scalar and restores
dtschema validation for the third cell of mediatek,syscon-wakeup, which
commit 0cde051e5465 ("dt-bindings: usb: mtu3: add support mt8196") broke
by over-indenting it as description text.  If split out, it can carry:

  Fixes: 0cde051e5465 ("dt-bindings: usb: mtu3: add support mt8196")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-mt8189-add=
-usb-support-v2-0-9021c5fe2acc@collabora.com?part=3D1

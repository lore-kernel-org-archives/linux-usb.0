Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832414;
	b=LrroQookIubnwiSNHTXO1vlM1st4mKsE0WKGtKYrCx5pdtiQuYe9jRY+i1KDm6zeGdG5
	 wIs+a2+0359fbVyuPNb1zbOFr47qXyF+fTwpg8NTHoXXmac3u5RfJ5Wyal3awDsz3tc1p
	 ui0BUdLhZIlzFeR5y/PgbxORtIS2NFWl2OLi5Owa2cDLXt54uHYFrDnMFKo6nfDCN9/pG
	 w/DurSwgUjK60aibrW4ZajwyRej/BAZxJ7VAnv2Jjs8r3MA6r0s+otVsjvdjO5lxIzso9
	 P7+HjVcPvfPXxx8tPhc3+fOCEjZQnQj+zzTB1K0Kfm9a66ifdqJ6pZ6CkkgOZrHJmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lldz1o65rQxIhDEjWM11UBO75urgcH2jn/fTsxGne4Y=;
	b=O3NBhEdGmmEMjt2pw0DakBojzHTsWLWJgE1vEtfU8aI35TOJ/iaHXtVibHd1qfDEzWDd
	 dmOxANzl79Qf4ng0U8lLbC+DULqGrFfZfXfMfinpnpapUv21Jodyex2B1y92ZIpy8Xm09
	 5FZj6W89Asi8q31cxLtZP1F1dHUb1orZV5D/5aLtiAtPyIZwk6owJYybXTPdAMygPxnSA
	 Q0SFC03bK3qPeC6aEPPA4biIZGyPEyVvn/7wDv9IayvYam0rCc30N10X0FSBLgC5tRmad
	 BuS0t7QGMGpr59tLumfsYMDR5I4/YF+G+TZ609AI3B/W/4Bs3bEo7Ua2YDnOEpHIohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlx9HB0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D47E606A686
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 16:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlx9HB0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494FF1F0092B;
	Wed,  9 Dec 2026 16:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832414;
	bh=Lldz1o65rQxIhDEjWM11UBO75urgcH2jn/fTsxGne4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mlx9HB0CQLcbcDpEHWOGLsG7kB8M3HEF/9z2g9sVbeFnPy5cTHDKhlpWxdg2xD5vp
	 JOqXkoXT2iN3BBzNWnCcbxmVLcnOSeoEggMZR6OpcEQYWAsW8x+AAbk1m6sdP/xDfH
	 4Ij4HTz6yTDseNQ4G3f9MkukbOQj5dNSZZCb/0tNiCVorgnwR7O1vNMnSzQ78NnBcV
	 8B7nbFN8ae0lVyw6QZYuNkZ0WuRSC9UDpjNhNDMt2+XX4hSHcnFwzV14eQRnOn6ieV
	 sKjsssoKnKmhVptnaLR7E2DDoj5ByDi8m8lm+hXl5toGzeFuiJm4AIs3po00usqrca
	 4GB4oDLggdNTg==
Message-ID: <sashiko-outbox-259140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/14] usb: dwc2: fix low power issues found on
 stm32mp1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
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
Date: Wed, 09 Dec 2026 16:06:53 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 3, 4, 6, 7, 11, and 14: no issues found.
- Patch 2 ("usb: dwc2: drd: restore overrides when no role is se..."): 1
  potential issue (1 Medium)
- Patch 5 ("usb: dwc2: hcd: fix possible successive vbus supply..."): 1
  potential issue (1 Medium)
- Patch 8 ("usb: dwc2: fix resume with retained internal power-down"): 3
  potential issues (1 High, 2 Medium)
- Patch 9 ("usb: dwc2: fix recovery after PM domain off"): 7 potential
  issues (1 High, 6 Medium)
- Patch 10 ("usb: dwc2: clean up old role on mode change during s..."):
  6 potential issues (6 Medium)
- Patch 12 ("usb: dwc2: restore peripheral mode on low-level enable"): 3
  potential issues (3 Medium)
- Patch 13 ("usb: dwc2: platform: fix stm32mp15 detection logic p..."):
  2 potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 5,
8-10, 12, and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-dwc2-low-p=
ower-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com

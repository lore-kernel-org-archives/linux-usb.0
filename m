Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643119;
	b=yihp09D8sVzZz5MUDcKvz+K+aabBXQmZsyK1ONmxqyiqTkeYkmgGHtzKyIx//G2S4N6l
	 4V6Oig356Rl67aTOwKldDA+0Z7Lj2Cbetna8QlZfT5TENaiv6d8rHJkkKvU2YsPqJ+F2h
	 Fgc8yuoIjrgVxPnr1xWzTwE7TEXwjESJ2rHXpt/6WWbaOrUHtdvhyLxrKo+FlbNRxyACK
	 LrOF13lo7PRnh2IvIUKFXTJN5/VSNZpeVSTOiypXiskdhsgrMruPf2MvDycA1/NaNe9r5
	 /eC+TGsBGxZuD0CzzjHhR/f5r/CGo2LPyV43scrg25X6HNGGVmJ2Lc7XkssKvSUXBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gqhM4BnnSsTp63luwdSBzqzFLbIbsn6BX0vjxZvU6cM=;
	b=u0A5dCyjo2PLjV4qxt2XzYg3lvqmXkvRDqlriyrtitVM6PVlxZhaXiO9OdxM3oTjm0By
	 q68azE4PV2Zg76kDAubDLbG9qJ5Mb/n7bfOH5ngk4ZlFsy4nernQmw6O7vtHxZJcjTCtc
	 43/ghVMjjaaX2yUOeVimH01LnLgGYGwPH/yZjaMD6Tnjf/IzUl5eUitEYB9iqqb8mUcfV
	 5imoTQUwLE1YV63KFBYefgrtJH4EXsfvearZHjfUmDkc6Y4sTaH1dIPQj+xhKmxJyWnOL
	 aO9oEgHYAFRvFupW87/orj0ADRch4e36ePejilKNYC28l/Y7czNgL3B/s2PMLQIoxFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUpJCMaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA44606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 11:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUpJCMaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636661F00936;
	Mon,  7 Dec 2026 11:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643119;
	bh=gqhM4BnnSsTp63luwdSBzqzFLbIbsn6BX0vjxZvU6cM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NUpJCMaDcMWMbRILbNHKniq4LhckI7gNOvYEe9tid6X657dWAu2xxrd7yF4LYIGjQ
	 PwYaZGbHx181wg7dyt+62dPOk7/WOb5l3M71MLKPfwAvHrMf3e2SRXjas+ldcJ6cKk
	 pj/HcmcZVD5m+YAyZxDl0UF3VozwkXJIWwRPSv3Gc3yNWzVRK/2gU9q1qX6DT+MUnm
	 HPtaQR4+L0mJyjkSAYlUB7P3KyW2+Xz8/o6TaostJpl5IPlfPkVs5dMI+/M80fe31j
	 jyJL1OJpXKWDl+qT5dYkP6WDVS/WDZ2TCqjxTvyILxfqQK9WglpG5Dlex0HLl8ltZb
	 OP/I21LfyOKNA==
Message-ID: <sashiko-outbox-253910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/12] usb: dwc2: fix low power issues found on
 stm32mp1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabrice Gasnier" <fabrice.gasnier@foss.st.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:31:59 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 3, 6, 7, and 12: no issues found.
- Patch 2 ("usb: dwc2: drd: restore overrides when no role is se..."): 1
  potential issue (1 Medium)
- Patch 4 ("usb: dwc2: fix a possible interrupt storm on stm32mp1"): 1
  potential issue (1 Low)
- Patch 5 ("usb: dwc2: hcd: fix possible successive vbus supply..."): 1
  potential issue (1 Medium)
- Patch 8 ("usb: dwc2: fix recovery after PM domain off"): 10 potential
  issues (2 High, 7 Medium, 1 Low)
- Patch 9 ("usb: dwc2: clean up old role on mode change during s..."): 4
  potential issues (4 Medium)
- Patch 10 ("usb: dwc2: restore peripheral mode on low-level enable"): 3
  potential issues (3 Medium)
- Patch 11 ("usb: dwc2: platform: fix stm32mp15 detection logic p..."):
  3 potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, 5,
and 8-11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-dwc2-low-p=
ower-fixes-stm32-v7-0-fd6360a5950f@foss.st.com

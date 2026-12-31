Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710869;
	b=qgW4l/123Nu3UZ+pu2AHwN17j5Ib/I45vGm13g8XBFK4VPJUzEFUVv7JuhOhacl8OvQr
	 68ASB68SYOpQPPGojN7/9I3YVngLsmOAqbWJvvu8x8S5VkwF3cwWRChPky2QTogxszFvl
	 g9b04dXmtecDKbbaCqs1EXBEjajrU6EnX/P5Dmx5Fn4HQ3HEVA0VjI5wDJPPhXnCBHjK4
	 yp6wq5/oYwvOzu2YicNwTyVGqRJd2j44x85Em7WLyyKPl7rm6bkp+SK1rgTcqefavgOmy
	 TM3Gemakh7kqkid5dL9SjWS3/AWJci62j2+aE9HqZ+vAoiyZtzldnSZoNOdaFc5szKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OdBLzQKUGmtYJMPmsUH8yQzAJiIUGpU7kY2q2rA/tiY=;
	b=wIiI01Z4pnUMVxIsMGduh/kR4k5Y3k4z/01bYeMxhsXcurszph0IQMqOO6zAuDsspLF7
	 CyIQCMpXrov7CZcS7Lw/hNzHzc0SBZzpHfYRztMS9M16hJZ+98wm2PvfdqL+IKb24+yno
	 L1mkzKXeHrj6g+aZ75/irUsdx+onQDpyjrqsco2qFrcMRA5WKNd+zGMQLrOLLhi0ItKvz
	 HM8ZfkPgrH93ArE0J/sfXWuOnsw62qLHAUjYXWdnOwHCBzYG6gf1b/Yetj4w/6BU7qBY3
	 IekoPoqExwUb01I3VvTRb8tJTuvfqqz/wPBXSj4yELwnwF3A8LaCofGVPeRjLdVi3bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsTulPzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EE2606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 09:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsTulPzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9241F000DA;
	Thu, 31 Dec 2026 09:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710869;
	bh=OdBLzQKUGmtYJMPmsUH8yQzAJiIUGpU7kY2q2rA/tiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GsTulPzPdoo7UEPNzgGTeYlM1ZFA7f65aDmKFkaJKXv3XHYWkvqMMVl12SvVltUw+
	 SY8USIGeZhgq3qnQEL6pdysnpHy2DnIbKV28HXxKTk60wHF0ty0wZ2+K1WXtaqIepc
	 VoX6Du+yvg+uVcQ2WQRxgad94ivnA4SDnEGZp4IYIUNN34sIQdkkhga5UBWWipGcYZ
	 rALbsk5fmV+of8/YyHrVZya0GYkLESAdQhXQXTvZq/9VoEK3nX+LK+P+Ku9nvPCu8c
	 HKbdncaYcj2ogICXFwhN5yZ//sdfB7MRhvtn/az5YcgHxhjVaF787NxwlIOb3fwuK1
	 TW446+4imgvWg==
Message-ID: <sashiko-outbox-293823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/13] Enable USB3 for Qualcomm IPQ5018
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Moussalem" <george.moussalem@outlook.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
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
Date: Thu, 31 Dec 2026 09:54:28 +0000

Sashiko has finished reviewing this 13-patch series:

- Patches 3-5, 10, and 12: no issues found.
- Patch 1 ("dt-bindings: phy: qcom,ipq5332-uniphy-pcie: Document..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 2 ("phy: qualcomm: qcom-uniphy-pcie-28lp: Convert to PCI..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Use bulk..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Assert re..."): 1
  potential issue (1 Low)
- Patch 8 ("phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Add suppo..."): 1
  potential issue (1 Medium)
- Patch 9 ("arm64: dts: qcom: ipq5018: Add USB Super-Speed PHY node"): 1
  potential issue (1 Low)
- Patch 11 ("arm64: dts: qcom: ipq5018: Add clocks required for U..."):
  1 potential issue (1 Medium)
- Patch 13 ("arm64: dts: qcom: ipq5018-rdp432-c2: Enable USB Supe..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2,
6-9, 11, and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-ipq5018-us=
b3-v5-0-487dc1ef1241@outlook.com

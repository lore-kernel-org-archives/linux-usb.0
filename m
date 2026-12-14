Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247705;
	b=Wzz+d0gESwC/HdD4pgTAy8hfQyXjOWJtd3yEAGFBQh+OAqoP0ndY9SQ5BYPOyEdg73/9
	 ek/9iEHVH0QbO/BDKdyDC95YwRBhBs1VmbP3geRJh0vfW4Knv0+8vSNeY5F5RRrgWi7EA
	 fiIRabEjtbjnDpmJeoErBFMeIRdUvxHnVMhgOCKVhgphmEM4e7wUpGV37Pd0wtjdTBEuP
	 1e/5ErzTWScPvz4URDaMkWvBitRlbgEWORlmaHxEJLWKg4Mfo9YgkJ4uoMSGaz5LuRKCd
	 V7I9/PkCHeFNtTFwlUQzzja4xWc3xyoMCIx2567sdhDGAgS4iFaVoPeFgDnWwVEZ14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9gyRnYsVl/nJKN/dqXonaG8s0rYYUpHbUMsi374VCEQ=;
	b=YIvCHwAOFXhiEOEiAUs8c9/AQG4MUZepfAs9Uo0Q74aXgDC2noXrXHJqLwwoxpX9duhv
	 lQCZHN6XJzP2BBnGDt4jImdnVpFsjeL+b0d+eNrU54OqzcSANid7PmVPJG+vifxl5dTAq
	 xjEj27jq71V64bZkPye2GelfLySb2/tWF1wZ/0/FaDy9M3sotaRHPkGquageBFqCSkZeL
	 NYla9wE/P5u+qlSqmqBEtbiXwHPh7CMjg8Eb4YF/hS1mq10pFECUhmGWpcoDLlVWEKYqa
	 o4YRZeZq/KjAZXU9NI8AyKcY91qNkvdYdO+e1n3Pm+F0CDqj/pCU8CObqxJbkTO+HRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hwxf3/sB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A63A606A6B5
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 11:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwxf3/sB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D2D1F00936;
	Mon, 14 Dec 2026 11:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247704;
	bh=9gyRnYsVl/nJKN/dqXonaG8s0rYYUpHbUMsi374VCEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hwxf3/sBBTcPdNJEkwrvFRjUe0dTA4N2XaL27oE9raQg7J5GW5O5EWTkV4n7AUAEy
	 gYLhgkw2Qtdvu5N/UghGMNfuAnHWirpU1O2uZir2CI2vZiFfAV9fLZEMEksil1VLSV
	 MRa0oeUDb6AyyDh6PbD1RROqweGUCGOyrt8tKwtH1HzqXbBiFOIVMpui/yFMaQnLuo
	 DqLfQ93SeYIB3bIfvi0DaSgHbVeSOsSnPoKuZjhSFjzAWw9r8+xFa4fQl1gXZI1pJE
	 MTykDK7ci0C/iZLpDDJ1P0bGZ/0phvlvL4F7xnZ6qyBE6iBpgGK42ci34AN2NbQIbn
	 WbNx9h8aLSudw==
Message-ID: <sashiko-outbox-268439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/22] arm64: dts: qcom: Add initial support for
 Camano and the OnePlus Nord CE 4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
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
Date: Mon, 14 Dec 2026 11:28:24 +0000

Sashiko has finished reviewing this 22-patch series:

- Patches 1, 2, 4-9, and 11-20: no issues found.
- Patch 3 ("dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: documen..."): 1
  potential issue (1 Low)
- Patch 10 ("dt-bindings: firmware: qcom,scm: document Camano SCM..."):
  1 potential issue (1 Low)
- Patch 21 ("arm64: dts: qcom: Add initial Camano dtsi"): 10 potential
  issues (4 High, 2 Medium, 4 Low)
- Patch 22 ("arm64: dts: qcom: Add OnePlus Nord CE 4"): 3 potential
  issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 3, 10,
21, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-sm7550-soc=
-id-v1-v2-0-05cf157bf454@inferno0230.in

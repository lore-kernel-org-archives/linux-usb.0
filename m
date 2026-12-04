Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427405;
	b=VdkymFuPRQD/lPRu7XFKTt4bHCBU8zY6VefjFZBu/cS1J66Tozq26V5ogIC/pvkWrpvV
	 ozLYsvCHW0jJ2Wj2Dzyotujb4rat9MowOIOCQ+YWQ+mFsHKllzUHt+Q5GAySZ+35r8i/i
	 SUCMsZm/vjSsiEXuFgGxjnLxz+7XdeZ3WsE8vQR7CszgtA+9GiNqZRyqmmNQYzr2d44+E
	 fIKp8SQUj50MlWCCXis6WswDoA3iKTd4s9fGLMn7SLeu2d+MmElDnDr1Iq0lmckd/LDCR
	 znBgPMdAspluTZTaHOROyvaqdo2DC3mXVnbJ2sLxymsB0RnhlddysPOhrzBrZnPJPOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gzGIHonRqFosWDm3rxuozVwkNEsX7eX+gJFzEZxob+s=;
	b=gXoP5EO6fpbgkZVwDQNuHiC1QwAgAT1czVX2/+wus9S2bNoqJceVBjU6L/d8BiKp1xow
	 PNUjzn+4G4lFTf/R9LtFa6jExIs5pqAdW5ZkZV2rydIe9QMPzqzBqCPfggqlmgaCFC8JD
	 M1I/xvrWXrbcjXgs0nNwat05f484986ZYaXyC4GUOgOFoNTS1FxPcJlz4uVMrDERuOBcb
	 DStfLc21iXGwrPiMnN+mQoIzau8R4nL9HLnNVti0n7Nu1QtZ5Y5duloWhqPQQ/K44tzS6
	 Tj6iIVOdl7IOYL5SehOeA1MAaB27wauruwVHtg2xDbkmR4tyLv6CVUdnDXt3UvTgK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3UzbgpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E106606A698;
	Fri,  4 Dec 2026 23:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3UzbgpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F82C1F00A11;
	Fri,  4 Dec 2026 23:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427405;
	bh=gzGIHonRqFosWDm3rxuozVwkNEsX7eX+gJFzEZxob+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j3UzbgpLccVL4T5RRu8PNugQO0uPyZOkIBrjsxDsxvk04mpiCA0S4VSIkDhk6Ls2U
	 wuwtG7JAKsSXdWSx8ahGtToBPK5UDWPS4iG36OVqvjSaU0tzvp0N0UzaFCMhw+37f9
	 3E5iS2CWQLPiCS89ROQawCXVraklDOP8nfH4yglO/IyboQZp26Wbo8U9S/UYsAljU9
	 cTdUIodXe00sFVnkboHO19Yzj06DGYA6EpBHVCsq4OvRP0LuxPiid6t/VAv9KVRxrb
	 jfo55vqeb/4zaUPzBYKgrbSWtsusKfc/MKRXXNecddLNQsbXHfur+zh78LXVP6o7Jg
	 3OPwNHaH+3BCQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v10 0/7] Improve Qualcomm EUD driver and platform support
Date: Fri,  4 Dec 2026 17:36:05 -0600
Message-ID: <179642739307.1649732.14526338395612589275.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123182847.143892-1-elson.serrao@oss.qualcomm.com>
References: <20261123182847.143892-1-elson.serrao@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 23 Nov 2026 10:28:40 -0800, Elson Serrao wrote:
> The Embedded USB Debugger (EUD) is a High-Speed USB on-chip hub that
> provides debug and trace capabilities on Qualcomm platforms. The current
> EUD driver, however, lacks essential hardware resources such as PHY
> references and support for multi-port configurations. This series addresses
> those gaps and introduces the necessary changes to enable EUD support on
> Qualcomm targets.
> 
> [...]

Applied, thanks!

[1/7] dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing
      commit: 931e632655ccd9737e76a51769c2b774145246be

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

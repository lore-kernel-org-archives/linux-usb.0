Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884287;
	b=x+EHg9ufamWHM4I9immaz8aLosDrMVA0XYtXU7n7idQIqBrpcev0d2WelXfJCL+5L6TE
	 NWKGxhhzPQAnRu3RwK8P489iJwQnpP+bx+Q12Jp3wPZqCjfRNRgUeCUE/kRKR7L4y9nZZ
	 jmy70vEFo9RG2ghgKQIe6ASrm0kmtdLOl5FfKWQOLCaXuXdQGeBCMfx8wXatK2Oi3EVet
	 LLyt5Qe5/JEjn0jBXegPQCzZM2Es+TWFczu4tLU5qsSZI+FqdxOkishZl1gHHH8njU+5P
	 v+UiWL0sP/HwPa5SVcuklzDNN1vzD41hAnOiizXXuibrDVWD1SlsYZrn+CnAwzL31vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xromaHQ+Pxpy98tXoNICTAbS6UfDqtP4QrlSYnsPbbw=;
	b=W9oD7dp8zqaaePeXZpL17RPA66s4Nk9xXoe6jcJf8baPQCGRZ+bjl1e5REr4J2YNCAGt
	 Otdr61/+w35kVYj0YaEpdyiop0wWZ1erYOD6yXXF/R45TQXKcIUp8jNN78B/IhRh+gqVh
	 3UFjDvVUnf415DsifDJ//d9TS0WbM0B+WbzMZDVyFbkxSNCcnVA5r/zF+wu+2wORoaGgU
	 Qomw08cTuKCPhckuGOYpEdkDr4PwkFa5M4/4B/hCC0HjBYXx1C2Mvvdh8dGKbQv783szq
	 +wHerzqsa0u8W+QWztai1sV+2qVosvadaDhc8AHuOGI+cWmz9pvQqdo+su7df55mgWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAFDp1GF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA37606A31F;
	Sat,  2 Jan 2027 10:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAFDp1GF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD541F000D2;
	Sat,  2 Jan 2027 10:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884287;
	bh=xromaHQ+Pxpy98tXoNICTAbS6UfDqtP4QrlSYnsPbbw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QAFDp1GFcNFXt2MR0yt5FORGEmtwYJdYGGvIoh1WLl07vVLH8YXI2V7xCQ259Ubn4
	 5u8PhAF5sTG31jKnZmcXYgUodpmB/LUCbl7aaGHhWhxe4Kiznhgj70o9HXRX85uSc8
	 yiRfSNMko92z95zgYraioY/5KE4rb2Qr0hGrI3SFMxA6JGweUYkVrN79WtKHp1aXkp
	 bSSIPOF6WakJdbfOhwjeR3Xu+SMLmgvIaG2m1VLa3u7LRFFic1P/5X4OxavCBl4g2a
	 eOZ+FPgFIrbJ8NjJcL5viGMiVXP1udOySTknHJ2IZM/68A++wOFy69EcAc1nzdNFUx
	 B0YRT4eNL4VUg==
Message-ID: <sashiko-outbox-295300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] ZTE zx297520v3 USB support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: mfd@lists.linux.dev, linux-usb@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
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
Date: Sat, 02 Jan 2027 10:04:45 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 4: no issues found.
- Patch 2 ("pmdomain: zte: Add a zx297520v3 power domain driver"): 1
  potential issue (1 Medium)
- Patch 3 ("phy: zte: Add a zx29 USB PHY driver."): 1 potential issue (1
  Low)
- Patch 5 ("ARM: dts: zte: Declare nodes to enable the board's d..."): 1
  potential issue (1 Medium)
- Patch 6 ("ARM: dts: zte: Declare the HSIC controller node"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2, 3, 5,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-zx29usb-v3=
-0-2faf7ef5fd8f@gmail.com

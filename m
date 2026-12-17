Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514506;
	b=0WjkGP1k12dtgv8mx+XS8l9Vz9szht4tbsgwnk/w0h7X0Qssm1VZ8L9num2bZ33VLilZ
	 eP7zAfn6rYpiHFTZgPqihVDUzExCxVj3jD3yn15GTe3gBlirOrEf7FvqVaq/MHM+IWbrV
	 z8oRjKHdK64CSxIVudwEqElX4oZc4B/tZjTSZcbSh9i3c5vS51zLr6dDw1t+ba2gWXg78
	 wo9ULnjTXLvymGE5vUYwl7u+ZQVlP0tx4mdnqYTYhopH9qG7QplnsK+ZAZN8kKHWm5rJ8
	 dO4QBA3Qyy+LDq1RZS8K/vhGCwwy2eJ7xO0RB3ZE+kpGDNqISc7pfV6jcQp0+VewPOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zOelMetvoUQ8nrZaGm/nVSFDPxAwRc4GU7THelWaxnE=;
	b=1+I5qwmsb3aBKbpWPhdd6dzfSj3u1jEgsL4odUpNgpFnqvqFmZKCGtXNBOsDblBNQxcQ
	 Y15ZUEbc8P7ddskyCdsyQ5TchOWZWtbPP13eTvAhrSFOWrZNndNndPNHGCJ8UNClBDZQ9
	 Wo6NyERHlgkGz9yyP1EUtcfOg4VrB43MJw0LBVMljWYVcRIPe3NXMmoUjQqLmSzuQtb40
	 OqdFRRpy4qXPkh0lcM+IksSd7hNU6txVOqd7oQGfbYvWvSJzDEG3iUSnBrhQ5u1G4UnAh
	 B9mUUlHQrB0a1UKE4l8xN6TjDEgUUyYRBcFBRGIRSPztdDxzSf4eODBjRp5RsPC12bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9g35U8I;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3435606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3435606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9g35U8I
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so505265a91.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 05:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514505; x=1798119305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOelMetvoUQ8nrZaGm/nVSFDPxAwRc4GU7THelWaxnE=;
        b=w9g35U8IRDepgHtXd3Yz9cmdzPzJRGO2iholv+3V0+MISOiwPqdIiCgyQ+q7SyhKWo
         3RCLJuxGXseAx+JUWEi/Ju4mM0BU+NzXfMTe5iTrkdNCev9IB//nXwWSp6ZrFmk6gbYg
         ABu629Tq3xRFlZ58gfwpQXM2h2ucA6C+R4FRSjUhjgDc4aRSpVxpe79zeiJLeFgnslpD
         IEP47Ns7WeRdh09kzSAmeUkVovJOU+90mfBHwwWDXeFJiZa1lDqAjRt50qUJ0BSFPZnj
         8xlyzu1c0LiTwpL23/lUIPtv3+XLuNHf3wXC84dVH5kfMGiSD3YUF657G1trDKCMhMNW
         XGKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514505; x=1798119305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOelMetvoUQ8nrZaGm/nVSFDPxAwRc4GU7THelWaxnE=;
        b=PDllm6n8DcJvL1ikzS+aM78j5Vw4mgTiskl06c7su0MX6UUr4ie/1akuCrseSv7WZ2
         BC5hTIF6BShJ4hr7Ih1W43gON1cc69Sie90nUvbXXQmeSEXTxT+ZYWxHCi6e4HAc78V+
         kATVG5Nxu93tOqyXchz3Gjfq+t7ALnEj3gFlj7Y6v3aeGXLJVKlhraA6rpKlQY5hm0LF
         eeQzzZ/9Bs7ZIaItP9RVodLCuFhc9oJIE5iwRtuXvdYar2MIEIEsnC7yevtqZilMJ0gz
         l+d9kRwx+kjoyZfDsGFOkdwj3MT+fDGNtKVQe1jSll3/uHomeHQ+gp8vHB7HKQ8bghn1
         ehqw==
X-Forwarded-Encrypted: i=1; AL+hErHT8UggaaLFWjDqJ2Nh8r+ywjbEn9YD5gn5+XqrSqq97xOydh/PKtuAH7s5tXa8Lxdp7vX4zSRibGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKmlMKDosRRBfF+gZAEVtrXfIN9LtR8Gh7tkm9i4hr9MtPgzpy
	rPGXzdX8eLc++L/6FB2693iO3MXUWOOULcxAFEL9LQ7blSunqJe8fwn/jMEAdg==
X-Gm-Gg: AZFdTZddj7yUkEOwrHYIkiValAOQWnwiji9JNBAPdkqBPLxIePeN/zJkRFitTZmZSNo
	p1KxpFyOMIrIvI5qiEVrICGnhd9Lo3Aq9w+gDzaT6QSeWIBEsRv9tT8ZkSWiYiZgnyAPFkdJRgU
	jWund6vr6YbzJ04hG80woQWd4Bb9Skhi6XTRlAH7Xbr+sJHC1SMepy9olvgexgqSdGGRxwF/V6c
	LgDon5cZbgWZqE13+g6Owu82Aq+dkCuVu72rOai+NPwCCbrClV2I1gKuUvYjX3pUPfXqUy3CPbQ
	jlXb27YNIaRBFFgmtFgw8T0K8phMvupc3iprVqeUW/EFGKud8gRc+tyyj5Vqb9ZSLQtKTF90vzC
	3WL40najtZip4X3VkelDpA8WrpkY2OiDCgmMs1NRNrf0LCQsR/BX20OmZ92xhjeMlgB7uj/gL5Z
	Og6nqtRwX6g8iG2AdxVE3EMrl80IlLv87zNuTsBtiEcatVwk41WsQjo2WZ8wm38zZ0VSO28VKWs
	Poh2qWa6pRh6VAXxkiP8vGJSV5umHlrVyydooc1BgfjqZWC1XM9Lpo7YDD7xrjs4epQH3MjUBSW
	+06DUmX1v4vF82KwTLM4YhmEwZUhhvmhwDJLsRebq8pYdvVKn0cStlQV3psGPA==
X-Received: by 2002:a17:90b:270b:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b97025ac04mr1492505a91.46.1797514504879;
        Thu, 17 Dec 2026 05:35:04 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm8118122b3a.34.2026.12.17.05.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:04 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	Neill Kapron <nkapron@google.com>,
	Dan Scally <dan.scally@ideasonboard.com>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2 0/3] usb: gadget: uvc: look up linked string ids at bind time
Date: Thu, 17 Dec 2026 13:34:31 +0000
Message-ID: <20261217133431.105480-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214152141.35250-1-tkdkei@outlook.jp>
References: <20261213121723.416792-1-vineet789thakran@gmail.com> <20261214152141.35250-1-tkdkei@outlook.jp>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 03:21:47PM +0000, Keisuke Tsukuda wrote:
> Could you coordinate which patch carries the configfs locking change?

Sorry for the late reply, and thank you for testing this on hardware.

Let's go with Haoli's series. Its v4 carries both the configfs locking
and the UVC string lookup from my 2/3 and 3/3:

https://lore.kernel.org/r/20261216135805.479819-1-26031212468@stu.xidian.edu.cn

Greg, please drop this v2 series in favour of that one.

Thanks,
Vineet

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367969;
	b=osf4q1Xih3xnbyO1jv5kOEh9t7uXuXeebV0ix3FL/QRXvvk0CTsC9KhvQbltn4lSRWXr
	 9hWGDru+4frT43lROAasBMih2AUpgjvJxQGk3DxwcJOon6BSNswyqdT56OVoJ9X9VEJmP
	 dFbBEwCRoIGjPFcWgHSWNxZ71FswDaaU/86ylgv2PJm4HfJOzOdTSr42/SXTh4+sNfDc/
	 +BAeTwjmNvWeWQC1wUUDGA5UGeH8Wq7q/XIivjpEvQFBFdGz9AvTnTS1Ai1JqE9h8txQb
	 V0VpXYpE8brMLErsKH/p69a2SGipwe/ct3K9KXpnA9X7jT4d8bOefo3suZb8WSM/Zmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
	b=cPIzTSzojktxW0RB600w0gUYTbvjjZoQUsLkCgY1Y97eS18Qg7ZriJJoiqyZYiKI0KPq
	 mmxNT3SnQLlt9Ir1QCEyyNL5QONqR2QENK80VsacnrsDiYPYEdE51OaVyG5qDAquxRGqP
	 jUjg1cri55FiwqfDUIuZqRh9wgoJGq/WZW7LEg4nqPux4jH0rf9xbqHR44G4TBzpkHO74
	 rR7PbL6UKzMUTO2GPlElNnQqHSmqK9ZgycUKaROnmN3OvH2ii4lPyO5etZGO9AXdS8SmX
	 Msxkd01JbSNvfL8mkQg7ovH53BCNYfRCa3tkPu0H9D+78+3MZaAjxEVXbIHj32Z+d3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwK0Algh;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74068606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 20:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74068606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwK0Algh
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso597931a91.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 12:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367969; x=1797972769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
        b=FwK0AlghpQjCzjkmSJ31RJnQ3dnKDXR1rpAyN1m45Oncpm1NqZ7Tuz8Zc6aZdIangM
         9801aNnOeAFm3IMAxnlJV87J2IYTlXS9yQnYgiQOrY5EtJv6iKFkkCFwfs9TMmpVeu5k
         MA6wOq7oPbVS5iHsxoHNOnf15h5XszzGVHtlTLVoT7OZpaWjyLrOj8KDzxYqodMw2aRl
         6fH1b9kybT6Rr1sYD7V6GNKEC9EEMhxP0SO6PXzCCG+GETpjpSytnaR68f/3N4JtD2PV
         +W5BdB6Xn1zexqTKd3EiCjlVCndezVQaF5fY8ffQNpbhxAZ/3Op45lYTxO0dzbEusq6d
         e0Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367969; x=1797972769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSMmSm2vsHEi7nY/uP0whBCl3ERx2eu+ozPJMPn0TQ0=;
        b=KB9fxgKcw4eFhFqUtojE+AICzasYDCu8UokAnx3y+lGOVv+2D/FDbFxasf6faBw9te
         HIU7p0toH1pxhulZXDjT0G75bFIobsECPTprz6B2akQFWLQKsD4GF6YhZPNxBRqlsssi
         rNoDCjSeKpsNCa2Yt8mwUlbwvYWqyJMDdE6SemkNVDKp8S5IiY86xHdg+bgSQgdHxx4V
         ZhHh6LN3zE2uJZFfEfXOv9TNtV1dygNephBJodBrAv22eloVQ7i+O1gGFFmNswI5ydzd
         HICRuu7Uc8maSi+U1EFI/nDGilYzup56kNkeilcaPNNRKr14AmOuFgdmsB60CsRuZGlh
         iFfQ==
X-Forwarded-Encrypted: i=1; AL+hErHcy2YeWopDJnsvPegkT8AOltVvjTQUVIpMgzhT7HAy7jgPp/iMg1QL+lterSZs+G6jNHAuSw9m9Q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnntv0QCuWICez3YUPsnr4C6glHWfjTHa6RnoAeij3WCVeHJDw
	JpyKyrAN20TfkLpsBPwta2L01MTm0fyKui0vQqIutPYzVjQkuiHr2E05
X-Gm-Gg: AZFdTZdN4JlN69tLn/5PMCrYRhZbR1lVcsdxlaqVxZk+lGmPXS8C+7CD6YVswHTt+A4
	nwnp3LuLnqa2QLFHp5ElR2KQEabFU4dZUHUD/VkTJUs4EzY2lD9iRBh8EsIhSkF2qeidxiTNYf7
	XTpRbPdGmO3jsUtBc7eVMnDEzHOL9CXmi140s4nJRAQgBAaimeAxmAiTkZq2n4OSbuyGwXnFhiC
	o8fu436HpP4oks2PPPrE76laEsf00EYFtpzpbhR3jB1CSn3roC0miX/vBPsxEJLkpT79aNpRziM
	fvSfseLpw6tdATf4YcD0APmGMqFT4fwM7nS4rDyVMATep2V6QT0X1JMiK3UeIE1gN2hFzV5GNYh
	DCGCT21z+XZ2x//l6XKv3v5+8kVvKBqknNRJBiUkghN5NCQVZL8shLVhZD/v4lQHh4oKbjRVAy4
	NGxuiBH84y4tm/64OH7Laic0ByOmhi4GahAvn5RohcRMsEb1p5sg+p3ga0jhXAtw6fdR49Pr+q5
	c+pz3+jq0RGkbQjki1/fQJHBekkedkoAMBDYMrwe6K6IfzVRqsbPXuLuZvaioI7F0/IDIbnZ4EA
	nBcMGoTCF8saBNFUq1DZbYIdRIEzl1VQjCd6splcKZ7EwOu+u8fzOigfUyraPs/xyHmH
X-Received: by 2002:a17:90a:1681:b0:3b9:47d2:d160 with SMTP id 98e67ed59e1d1-3b947d2d1famr359054a91.9.1797367968690;
        Tue, 15 Dec 2026 12:52:48 -0800 (PST)
Received: from penguine-hp-laptop15 ([157.15.88.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm5938262a91.10.2026.12.15.12.52.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:52:48 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: snakepilot10@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	lovekeshsolanki00@gmail.com,
	pkshih@realtek.com
Subject: Re: [BUG] rtw88_8723de: Wi-Fi and Bluetooth fail after warm reboot
Date: Wed, 16 Dec 2026 02:22:32 +0530
Message-ID: <20261215205232.25377-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+fxq6gUYJf4L2r5ENQAp-g9TUvQ=2XSj5w985nqdwSxC2Z1gQ@gmail.com>
References: <CA+fxq6gUYJf4L2r5ENQAp-g9TUvQ=2XSj5w985nqdwSxC2Z1gQ@gmail.com>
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

Hi Snake and Lovekesh,

Solved & Fixed.

I've already worked on this issue and tested my fix on both Omarchy and Fedora.

I've submitted v6 upstream and am currently waiting for review and a potential merge.

Warm-reboot fix (btusb):
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

Wi-Fi/Bluetooth coexistence fix (rtw88):
https://github.com/sudo-WearTherinG/rtw88-8723de-coex-fix

Upstream v6 submission:
https://lkml.iu.edu/2612.1/15501.html

Feel free to give them a try!
And tell me if it doesn't work on Debian, I haven't tested it there yet and will add support if needed.

Regards,
Swapnil

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005754;
	b=DVoGxdG6yQqVi2L8WOwigvSMW9l8gFUhm/DIpuI/5zJHPnJzFeNMySNDgLf4JnW6aLaI
	 haIrPGooJ5VBBuWu9ka70KucNjpn0NJOMOhr2xT7SI920pFXpnz7xcFUMYBRXBPvSXdVr
	 imCfTKlto1alwsUfjdlfo8dWJYPvHIU8VGVpzmyFzPmnnexc7wEfT6SJQ22kNIoiLPd6u
	 8PYR7weoadSPhFkvPMpgncMqQB/BLb993kiZmlCuH8QYqLeB+OOsFFgdcb3iwUckZfABZ
	 XXMlHTBbBULISe2lPixje6hkXA0pNMQfuUUFP/YnjFyRLl6rZ4IH68XzDf/2/Sv7X3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
	b=DAUxF2n8UMkT/EiaeDGFyPk2eHBRGew4gqSECscIlDQjIEO6WklRPful2gKL7TgLdDEp
	 St5QIShGGw3qOraEhXlPoX6pKk2YNGPAe0l7pi/aPMNU8Oik3wy5vV56XGgwfqwvxvwPk
	 RSD5ky/QXXJ92fH2Y5neAipYSKxRbrxKnBmF5ugAc/6fbYhZtv7hOz4T68+I79x+Ng6Oz
	 /1xa8LXA3BLqyBc4axx1kWvryQG7pjhD2a5uJM6I4Qpl9v6NulM15AoUcWZpvQEdxtW9r
	 /7wuPBt6HuDWFF2XvDG7kOtoymcau7z9+oJZQLL8TBI04Qp93T2DJ42OGpzxiNp1Mjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7090606A32D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7090606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ+R7upX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo606374f8f.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005752; x=1797610552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=bZ+R7upX5B4yx16O4nnwwMPAJ38+6H6lmH1YX48upCziOqGfuB29lYOWwYgSgyWvE+
         PffqvOBrHSXpSv1UVLjwDICuhuPKc1J+Ix0k2MIuR9fVyyHv3t9bRjMIJGUyGoBlmLPQ
         8aaVLA+6GCmf106TzDvY0SrvrLrAOMT0wAlQrnURuthmHEyhFAFnLKqphV/AQnjUd2yX
         8pBJC10tX8qpOBBAA3XBBxjHIezr1rQKGS5G2mZmORkm+m9FpAjksqI975FN3yX1ZZ6Y
         sVOqz2vN2X1gHIsFBOUG0sAPtuJWTytUkKT2zC3PbfixNvSah00PKEL5wObNePGeluv8
         Le8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005752; x=1797610552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I73+pr/8L95boXkQsgL/DgQC0diX2AT5DHPXZiWIfAs=;
        b=uhe90N8ADNPc14fR9Zv9ncpl4VAM9Sn/dVSVaNFaqM8w3kDSRhM6ZSbDmO8sqJ7VIN
         aVmRi/xSAcVLPXKm06Qn5NMzHX+436tD8icQkc1kXK8pUXB1YQssLrObhs80/rwgjR2c
         OL1Qq3PkO9ZkpGD9SPRGPDDj8nox1fdGZanqzqtJL7nihDIoQDKfluoue9OerWHxHHiG
         IiAS4GrFF2gk4PKvGWApr802TsSJU0xQVvdAQVLBGdjniTFIyiFM9kdBStcQBy2nojMX
         0FQFkeNYCalqV2DJqfxGvXqGoC5vuCP3dzcr9AwroREjbRyg9iIkyEYxe1cYxZFGFQV7
         T2tg==
X-Forwarded-Encrypted: i=1; AL+hErFIiAA3dWQQqf77Nttua3x0NdSWBLKwIg8vraJyqFt5QHA7qmhNTnWj0tDK5+AxWiCxdpkOtKdJ+Qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH31MmjKo8NP9mPwBd1LNXzDj7cJxK7GB8bt//kioMIqu6iRY5
	aplPmZudXpUCuWPAdam5NvfYTkrXCC5Wka+lNcLn7/GrR1mqXTwO9Tft
X-Gm-Gg: AZFdTZenVe6emZRmkoH4jW7L5wHSO57bREYRsPTo+tWPtOmHmrm8/KEj6BGxgPAmSVO
	wnBpg5KpGVmfJG2n4/H5Zw4u5N+KsSczd/jbgYkiE/l0Lz+8T/EiQmbWRTg+ij4k0VKJUkyBuMe
	/UDa5DWz35Cf8EmO7AT/MjBUuim3LW6u44ooDnWQIT4NZCvruq9pYED/vbysvWOiF0alP9IFcU4
	Jbei6wHhNkcgLNsor7xjPff+/rrw2QrqUp6SgdjRW5dapP6oa/8yj/J3cp8UZMYIZMZDLS9i78s
	DGGRNcmyQHSN0+rWC/6kKNM3R21RUcdxELJe40cZoJVaHekWXEEitythAQJUjKTPRtC3bWIRF1S
	j7CwBKKmkRpQ0QMf/PbBsfDk6I6+c40EXaEMOwixzNRcXGGA4OGxCRm+sKiCyh9KJp2YToTTgjj
	hNR2A2RTETuHA0S+Ic8XgBGlL2/euPuFIwAvL5dhFqnh2MrnxTXPAYngn+gOa2MKnTPymilnqrQ
	z6ZzkyK7heVPjmzrgVQCkqOj850mrl6tLnVp9r3P0P2hOr2W9tGFc8zuCIKl09YKaFMHovZKbC/
	c3Tf7K8f7xGfQEjZMolSp4YFruqOnjHA3veEgIcbxoxyZCO3dlBh86kQoWixsScN12/qBa/tBgN
	7sUc5QI0tYWxZVZ2Kzg==
X-Received: by 2002:a05:6000:2004:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4e393813044mr4630208f8f.25.1797005751706;
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm3490661f8f.5.2026.12.11.08.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:15:51 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:15:41 +0200
Message-ID: <20261211161541.159-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
References: <20261129134442.579-1-tvlad744@gmail.com> <20261129134442.579-2-tvlad744@gmail.com> <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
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

On Fri, Dec 11, 2026 at 04:52:36PM +0100, Konrad Dybcio wrote:
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Hi Konrad,

Thanks for the review and for flagging the Sashiko report earlier. I
addressed all four Sashiko findings in v3 (ucsi_unregister() state
reset and lock in new patches 1-2, ucsi_glink state re-read,
ucsi_register() return check and Fixes tag in patch 3, and
QCOM_BATTMGR_TAOYAO in patch 7). Since patch 3 changed, I did not
carry your Reviewed-by onto it. Sending v3 now.

Best regards,
Vladyslav

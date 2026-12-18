Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596652;
	b=rhF3NodM3A/VEpBB7nXi8RFpKIBMDtXlSEoIuSS1LZClUEJzt5aVhGkCEyPFLRJNdthi
	 rcsP2TwXFcHfN5BbiPy13iE0hwJyq9j3fWf65XOXdP4G+AIuCKVXtpPDeiYUi8JuGS7xe
	 iIBTyfklYXgtXJBtTk/TowecQKBt3uEWex2bo2rdf1akLPuMWAHtEg/ZlmzYaN342uGdI
	 hYN67E5nmzDMG+nH6mTXReFouztdXEr2bkN2XxJNcDmqqem9cQf3gjDsRT203BIUFYtDD
	 FzueA+Qa+h31GcUj+abn51clspdKq75NLS1Prlm9VMPKWQNOH1dS1+QfA05Cy6vTlNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
	b=1V7iSnx1Tgn4PWjfz1YtswEUCOCtKzSO/btX1RYi5GAj33v5m7/ZFdm0PK6uVELSAYPU
	 zC4rgNjwBf5B8yXOhpaua1oAvdt4RjApUQcWPyH1KptWZ9YYxO77lvU87YM/kTugsMxZ+
	 2Ege4v9tnb6SpoOrwP0uPGc8MxoeX+H5cJEsUemL9EEyH+ud+zJXVc6NT48J5+d7GC7QP
	 ymvFP2dh+p9IxNmGQbn1n6CpBpP3Y4HM1Y/hzhRbbpqhbqeM+ILkHeSQGR0AFOWTkQsLH
	 Wp2U5hRgjubKjwhTXQEM+7qQw29nkqpNxxT1rCufiFD1uANO3w/bRFeM88d5jQ9RY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhsXWUpr;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE80606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhsXWUpr
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2511202a12.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596650; x=1798201450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
        b=PhsXWUprh1Ekphbigf1gymyWOvhM36An0xVK4v2SYYsh04UiOcvRt2VxFqYrSZMkby
         g77Dl/UbaHkxCXLFDGZ88bWe+XiHG1+NCCAsnOq0/R89mys5XK+37qR2YAl42HmhRiBB
         n/UNJq7OLDx58A8vzyV+dZjIXHmfY1YTg9jvNliPBqD2s9ye3zYPIVAWvfIJH4r2bMVZ
         6+CBIcK/ig5bz5sjPX39YXwdPQ2o1VoSf2yHPoc1DdBxKXdi3/8BCDdDYl7zg+HcNDo+
         01m/Sa8Obef3NHB+ag2zcU+b7FCXuuhFah/eiQzfK8dblg0Cwz1d1qACXMrAUwyToRwc
         KDGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596650; x=1798201450;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
        b=ABrEFoZ/1ia2nxZAZTFusQg8Zsu5Z42z1Bj+yJw4N3flzNYydnfOEcKu4/nb88gFT4
         KOmvJHzf5rpFVkT04ri7DZrE6PM2Jpbv/+Qr28dH9Qp92gZz3ON/8892QqMSsXIF0djy
         9PRwS4ZadUZxDRI+qgMIysFC69b9ajVYUI0Xcaette7VUdOaS4q/P6bLnV/P8WOeKToK
         Vm4ntUQRV1cqFLmbznT/7eAYK2ls38+fuF0kjqzT97+a7TfJ5MD0gTi66tIy5PdNFubs
         GJBWYh8P6Ee1iyHx3Rp0CVOPJQjOjGFgunRGd+G3W4RBgNQxTT5xBLrf50twy9R78khq
         jxYw==
X-Forwarded-Encrypted: i=1; AL+hErHuwkgPdCwtc5+HS9aaK1H7TKUvx+24YoHHqfTGIsTWmJ3S70kxa+138RVxyePewbCxRJrL1Gq2aUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3IytrRsP92caD1Zd4NcEXrr2uPKTF29x/UTLIm1T0Ki6D+j+B
	QSA7smhqCnZb1TDCylsIexwnRyq7QXfUeWvpy02YHk+G/DNuyh8aF/EP
X-Gm-Gg: AZFdTZeWe4W3NPfrf+28FKEie+7j9+O35oSxai199MZ1Waztds5JabWCx2anwK4Lhoa
	hkNWDSNMaMU4us2eYKJC4ZxOnYFj/+GNTRsfQZhl0hFTbobkOvDLXiIkVTb9ijCwBnizG5hbUI+
	SEKlB6G0LCemo/SaeoJTpU5N2OUbMrZNZzP5DR6nAytTrMcpmsY1xqoY9Qw+uo2KXOpvLDyBmj2
	9aiQuUbPmNZuGF4IlhE0aPp3rfEqozmInA/IQ0Dn4Cr43oiyhwUEVWvRCVREezHB84703xxSkMH
	wv6e4faRuywBZXvKcuycGlXCFH3i8mWvzfUDocLVZsbxFJ96nn7kow+R1/BHRjHVMiXXyZKPcnE
	rrb+9hiNaXkrL8N/mMl69RKYR/+STTCaNES2Fl4HwcCORrfQsrUd1qmsJYHHmAQw0JJ5pETm8Jj
	J8gz1btljXwHxy17abSgAQPsrIWiNNdDHq1fT/Ho0zGlAllaICNv6oeRwXpFTa+7TMe3L+INR+C
	7UDuOKYrWPsGxs+vdwTXLUurCzAdPCWnncBGdFhTivZ8yeDexhZmfz00OSyVbxI7WYHtinD/SpM
	cmVQ2EZsIB2di6f7fASvONoH0RN09zsgZmhGXpWPZm+g2mfro+C7n+6z/8aw3rtB
X-Received: by 2002:a05:6402:13d0:b0:6c5:93f7:418 with SMTP id 4fb4d7f45d1cf-6cb344db77amr3316330a12.12.1797596649894;
        Fri, 18 Dec 2026 04:24:09 -0800 (PST)
Received: from foxbook (bfe188.neoplus.adsl.tpnet.pl. [83.28.42.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm14404886f8f.25.2026.12.18.04.24.09
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 04:24:09 -0800 (PST)
Date: Fri, 18 Dec 2026 13:24:16 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>, stable@vger.kernel.org
Cc: Andriy Nesterenko <nesterenko.andre@gmail.com>,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev, superm1@kernel.org,
 leungantoine@gmail.com
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261218132416.45c72c1c.michal.pecio@gmail.com>
In-Reply-To: <c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
	<20261217164910.7e56bb68.michal.pecio@gmail.com>
	<c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 00:46:19 +0200, Mathias Nyman wrote:
> 555040535119 "usb: pci-quirks: always assert xHCI OS ownership" is
> the likely cause
> 
> After that change we write the xHC OS owned bit, and poll for BIOS
> owned bit to clear on many systems that didn't do it previously.
> 
> It may skip the usb_enable_intel_xhci_ports() call if polling
> for the xHCI BIOS owned bit to clear fails with -ENODEV.

ENODEV bailout is a very recent addition, not present in 6.12.121.

This has to be something else - a BIOS or HW bug, or other patch.
The revert is in usb-next now so we will know in a few weeks.

Regards,
Michal

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619172;
	b=aKiD89Y0fkGDi4tFaGAwui6Rv2nZB/rM9YUHIWEmbRT5pvpuVsy+izKGKWXqNW6YD7Wd
	 xK9r1hN7n4PcVSsnucNzD9GSqbXF/jh45mPP8I0NbfyxbwRUY/Aijry1lTojN2PrbSXbG
	 GOIO/ne6tkdUce6OBrtc80tYOpDXjqxC4ZlXHTK0jThn8MoNB6WdDuNVCyRQr0T+7sS6K
	 Z5gFArZDU0skbtixwwrAreFzn0creectJ9cEXSSCNrY1Ps3GZTlJnoLdzEV7/gvSBqfQW
	 OyWVtsSQbdzBjGJSsu+UJ5RuAJAHilvDMgtH+UzRPWj4kfdkLHve5y74OERt0yqrXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
	b=gF4/w+k+ZOnzKY5lKW7ZUeICpoT8X1Qhk8hig6YNtgiQXmBZlqdzVTUWLw4Std9HeoXB
	 1DxpIRKirC0aaRG3in5s4mileT4L44s3wnxRh5Fja+uSKfZSEz38SdErsIgfoEX9XJoxu
	 iqXRUXbS2JE++LMKA4gH15xC57w9QiIH6ADJn1SW7JniQUM9SaGQSIyfMoxW5hsAfm5JJ
	 V8bhVkACsJefX3xgaw4W2izPgwaUB2KCkpvIqP8jRVgvkZXTFNlLjaEc01wyt4aA1Gh4f
	 a3giwmDLvtGVllIbfNIrje6fNA9Np3w2C6JZMcm5/1AGxeMKdFf9ImggyPuRmgAQfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4QhDNBT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7D1606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F7D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4QhDNBT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso21456995e9.3
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619170; x=1798223970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=Y4QhDNBTCm3c/t6GTPPLiD/xi1Sk2ZsfnsQq5wj+Xk40yQ7TiFw9sd+PodWCZj2MH9
         NHCepRr3p33fv7WI2yUdUCv4C8bFF2fxG8C671/XvppBwBaun94otpCdMjujOHWGC6uX
         bE4+02UFuwRL9STZJF+uThMimeviJ929+1VSl6FYWMkiOzu2rs9baLLPB8D5p1aox50Y
         dg10N/kPBzsR3dPCOFeZzhznIGzVexueKhU6B7Ktm7XvffSu16xuFdU4iaGYVofAynwW
         6jg3pXOC+rAhqUQ/35nxEMGODbirVozuLLb2P2eI8Eeikv16KQc0VpKFWg5/qecylV+O
         oCkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619170; x=1798223970;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=TDZCbV2bAPtgUK2+8luoopeNBbGUbWkAdMs4Y65X9/FC5RpP/z6aoSP7J14FQT4ylo
         azI8ADesd2ju+62Lz9TvOYVosSnurWQGtYEKtrLwLAs6ZiYR+n68Fg68/ITPkiV+P7vx
         X8ZfhnKKVhkvvIuN4k3rYiuck9LEgs+HjuxZQoiQZhX4WZDz+fPUGOsPN4q2bNdjBwAl
         MIR2mI/txRsveL5CXRvHSbLK7X4kz/jjK/5qDuO4ZUQzEXRjDWv/HaxfFycyY1YK1c4a
         DXlFuXDZbOT+l7tznYECgi5gemQOxexGqv5JDUDiLsQDP0D9BZp1O3fTZ75aEMoK44S5
         7E3A==
X-Forwarded-Encrypted: i=1; AL+hErHcj/j2vXpMXPaJ2r7yCBsnqukJA9ViiujBTKNk8FeyE17FDhGvr0rHE6x6s9QfQ6maJKlrOEiLaCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCuAwy9TWwf/eCR7csN8XQItUf0kvVKrEK74rBGPmpy4QoP/Iu
	Tr3UE4b17oxcQwS3mMajYXZuD1hJGk4wymXW/YRJR2dthhESMiOB9krB
X-Gm-Gg: AZFdTZdq4nUguO1VPXoZ0nJluKem5YRFdhwnIpnHeZMKFhIB+s1kQt458yy0J9ygLYU
	HGRlWF3W7xtqiyeatbeReGfZdwTCrqc2TpnOD/mxSU//l+1qXVXIenfnmmW09Z/oGOUzwi9idsh
	tbe8SqEVk1/t79h1oXOPL+NPedTBuSAi4psslGm+pi+xw7U+SxiPDGGvvqMd0UTNT6N3XecTSlv
	M/INyq4yLndlC1kAv45/tdn4BZHs0liKiS5JcNNPH0kQdHfPtgV97Q/N1xVdwRhR7lMD2eJ8BjG
	Ve9Jz6VYonNDhiDq6U14db/f7PwDHfOGtOgQ3u3ZOUqdXUK9wYPf9zq4LE3Hzn7ixa0tvp+4rGj
	JGi5KfWKnb0r24T97KfJBUFT5TdGf71+uZjaqdrmuMr93WPGXUI+/xYAZJkZS6j/6d2huRLb5Yv
	55rdmpaJlyrH39Tl9wr0blkLMG4j4ELaLzeh3FOe1T1vNq8opTZ28QJs0hfHjc78Etn+7Xk0ZPB
	q8vzd1G8v/Ry8Kmg+IxJw5hg6ThBUcwBGZBpwY+5z1S3R32h99WvVoFU6SFlKC+b0/FGWorFxQ3
	yaOH21qfO6nFMWWqXO2sjMBkangonFvfWmQgTb5czfZpilIyeKPA74U7mp52eG4CF/S7D17j/sf
	PAaBLqg5u
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bda5f671femr56014005e9.25.1797619169760;
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Received: from foxbook (bfi219.neoplus.adsl.tpnet.pl. [83.28.46.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b75d5sm11124535e9.9.2026.12.18.10.39.28
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Date: Fri, 18 Dec 2026 19:39:37 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>, superm1@kernel.org,
 philipp.plocke@delta4.net
Cc: acaringi@redhat.com, bhelgaas@google.com, gregkh@linuxfoundation.org,
 linux-pci@vger.kernel.org, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, niklas.neronin@linux.intel.com,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218193937.0d289b7b.michal.pecio@gmail.com>
In-Reply-To: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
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

On Fri, 18 Dec 2026 15:39:22 +0100, Michal Pecio wrote:
> This looks like a known bug of ASMedia controllers, discussed here:
> https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53
> 
> I'm shocked that it would have anything to do with USBLEGSUP.
> 
> A quick test shows that clearing the bit on my ASM3142 and ASM3242
> doesn't solve the problem (the bit is already set by BIOS). I will
> later retest in an old machine whose BIOS lacks xHCI support.

Done. Test patch and resulting dmesg:

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b5..23b84176c631 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1194,6 +1194,11 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
                goto iounmap;
        }
        val = readl(base + ext_cap_offset);
+       dev_info(&pdev->dev, "USBLEGSUP %08x\n", val);
+       val = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+       dev_info(&pdev->dev, "USBLEGCTLSTS %08x\n", val);
+
+       goto hc_init;
 
        /* Auto handoff never worked for these devices. Force it and continue */
        if ((pdev->vendor == PCI_VENDOR_ID_TI &&

[    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
[    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000

Both ASM3142 and ASM3242 still fail, and obviously I couldn't test
the B350 chipset there, which also has this bug.

I have utterly no idea why 800 chipsets don't display this symptom,
until OS-owned is set and then they do.

Regards,
Michal

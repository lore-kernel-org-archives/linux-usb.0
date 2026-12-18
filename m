Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566089;
	b=hTq+H/4/6Ff/nYlSkiThmyqj7tCvHAg7yXK9CDpKZWjodYo0CN5OiRtdrw1t8rQZRbSY
	 WRDSBrMsLjgQMiE/4xWL8H4ItNXf4usak7msvSpnPY6AC+6TCXd/OFcwVDuMsILiD8CZ7
	 /gh7Hhe8uModZrj65qheTo1mFUhOK8NigRmAwTEqQYvawgmNgz7ZVjiJcMN2QKWVzWa6h
	 mb29kPAyEzdVf34a3PFXGFiv1GFReSxAoXogsHAG2m53iVik8psFJMY3Tdg+WAo0/y8+R
	 ABVY+ed0NtxWlANx476kV3nQUtzfOlSIhXO6yTh4bNEm0AFW1FASworSb1yvjgjFJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6YaNEHu06d6MUk95hUCQAYr3xvC+MMEoHEQtahyY1ww=;
	b=FjgDcBQKLRPwZQBzARgWrNa8ciQiKmuLJW1s0FjMKwpGqFYU27SZ29jxFekiVrAqOGnF
	 AvsA8kNmq6Kx6otbomp65Vogx2cof7bNYuIDTC6yddIjOaiIiIpKV/RgujUvh4SMYu+8A
	 sMVXYJDOn4cGP/hln0beLw9uimx1zqYSv/mrsbzvpG1GYHcr4lZ8WnxafxufQgzsmpS8B
	 7tovh9PN7WTLYIlyUg09OlWfbpdb0B1REOGkeumN4Hux2UR464YKtFYdtsKPkwTpAgmoN
	 0ABaLf6mQhrLCpAD4KDA93xR22Xpu7lfXK4xV3f9Ba/T+sNbQzbM9AM4dGZE7Be9efA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ytXvv/Ls";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28A7606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ytXvv/Ls
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566b9e2899so274052666b.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566087; x=1798170887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6YaNEHu06d6MUk95hUCQAYr3xvC+MMEoHEQtahyY1ww=;
        b=ytXvv/Lsj7ZQXgnEdkx1erjGGe8UiarHPvVECYEKK8zLDz5JAtXTP3zFG3vjGtoZqu
         2kLE4KjSHOr9VaCQmtLdPY0oB7dfXSigGdkCS9GP82U8l+3q3990gJi70X7GHLZnagfH
         fJjyk4rRfkq6DysVBpqE9sTSal1pTiYjtMtCjddGuwyz70gjtkPyVfV48DhXT+jSh47C
         QZRscxmUriqno/fKZvmSvKti3IJ3uye7jvHbaCjM11Rzk8glyrnrbGppXF6Er6nQabtk
         HxL3BoaIP8qFjxEFIhR5afx8wTC+Fy8yMAxCa8Y9kZBqy54Tlf5VKomoTPPksaSobujr
         1P7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566087; x=1798170887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YaNEHu06d6MUk95hUCQAYr3xvC+MMEoHEQtahyY1ww=;
        b=LcCjFJd0PGHdu6+H3Nebo48t6A7uAtHhUlrhvLnRNw0eSkwAoPDciHF1P8Nd5Lc0sH
         aOhe0SxZmDSZvm3hEmaqgICyuqi0pnOXjo+cs6+hhns+QOA8cFZcNC0P2KpOYgKtIQrm
         smnVtfp+dNsf0ckydHPIeoAnYM7fEh0kzMCOtOeriZcsvwpSewyGtUatltzdz/lJKCxL
         jZ1hKgLHkkdcFEWhyaFtH1G+Xlr8HtOlizWZhFrloRCEifgR3179SpI+c8Ra+NjI5k0W
         Z+y9ZDLYWXNSeuAh+BbcPhnC1GxfFVn5puNXNzh7PZer3yXg2AgwodXTrC0xfnECsvhD
         VCnQ==
X-Gm-Message-State: AB4q+uH4TWXbTUSOfXy50uOsoCPnUXiSIeuh78BsMhxs4ohHSlhjE1YZ
	GXMXtRmsw0pKZiFUMhv8t0Q4BO8319qjNNRpZTK8PTCSpC8r1+dDKC19ovItjEr7i/s=
X-Gm-Gg: AZFdTZepBSyxNy8A8knTB65AcM+S4kPpUvhIBP/2zNpqNQsHPuMz7yr3JhXoQridNRH
	sR9Buo0zha/TL7WWKYhetz6YzGkL0XGEbMUtrODkqHtGtXVDnobbcQQcYr/ip/CCx8I73cpMhLe
	Z9EwyU5rR5rgq9y9+Wo+Y0jlPtCUKotrfRnv2FBCVb1JkYwqpLd4m8UZDMD8Bx3KbQdU92xBnj+
	txIm2F5h/Cse3j1jSrKhiW75+mFm6+GNRTrdPJU+bcQYtIHqT+GBF/wkMmmUARRc1FyCx/dbggL
	8tBavuwNy9mt/OAAt/d/dCwSuyu5nJ7ldHcked+0NiOw7kLqSYeXzntt8kBx0VL0/BIMSb5EC4Q
	wg3kGOhzJVTTvCwGDtTbfXR2G4qcdp8hPHt6dCAxhJ09gk4AFFDmXWMgVAFm8e/nU99D8l6QdIc
	pYAe2nTH01MPRSlLh42JPAEcNYoEI7oqpnBJeESvO6qIFOTuWPFtk1eGGdpzF9SjEYrL2kB+7B9
	PRRDeMJ4kK4/3D/zU6voYjjO3L/JgPji2EDz0d+zwIVvfhXE3LaOP/ODwNbfb5DHG/pmsIGYbeN
	770uVMxmG5V1TGr9n/UpL+6CQ6+S++iuq+089tuIEiCyyGi6JS1o4xQnuOY07X9Qn4sk8jJY20O
	2Pd9P0nb0K9C3JmcyyFEZoBQDWV8wXaftnRO/Iad381vXmM413ZQLxqvSfQD1Mw==
X-Received: by 2002:a17:907:2d2a:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c56a359ff77mr266260666b.11.1797566087163;
        Thu, 17 Dec 2026 19:54:47 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm5888666b.76.2026.12.17.19.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:54:46 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 0/1] usb: misc: add openxprinter driver for Xprinter thermal printers
Date: Fri, 18 Dec 2026 06:55:17 +0300
Message-ID: <20261218035518.10129-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This series adds a native USB driver (`openxprinter`) for Xprinter
thermal label and receipt printers (XP-58, XP-76, XP-80, XP-235B,
XP-350B, XP-365B, XP-370B, XP-420B, XP-460B, XP-470B, XP-490B,
XP-T451B, etc.) covering USB IDs 1fc9:2016, 0483:5743, 0483:070b,
0483:5720, 0fe6:811e, 0416:5011, 2d84:0010, and 1a86:7584.

Unlike generic `usblp`, `openxprinter` exposes `/dev/xprinter%d` directly
over Bulk IN/OUT endpoints without `libusb` configuration-switching
conflicts, provides `ioctl` controls (`XP_IOC_RESET`, `XP_IOC_GET_STATUS`),
and exports `bytes_written` and `serial` via sysfs.

Tested on Linux 6.16.7 and compatible with Linux 6.x and 7.x kernels.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

Herman Semenoff (1):
  usb: misc: add openxprinter driver for Xprinter thermal printers

 drivers/usb/misc/Kconfig        |  13 ++
 drivers/usb/misc/Makefile       |   1 +
 drivers/usb/misc/openxprinter.c | 347 ++++++++++++++++++++++++++++++++
 3 files changed, 361 insertions(+)
 create mode 100644 drivers/usb/misc/openxprinter.c

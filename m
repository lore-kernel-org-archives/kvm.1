Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037537;
	b=BRQGF5mfC984nwcOY8KvIHaoYjYSF0wSxAg2BM9JFrjDYrS59UkOZYaRfggUhzbPd7pl
	 OzMTMMY5KzvB75Oa6YQF2wnzzI3g46LIBRdj8Mrmjgh5znls3q7+r0iI/tsaOdBbeMlKX
	 Cg5snl8YZmwR80sNagOL+ngYV2ky9yrFR17ZAqnRPLaqmEuSb7I6waT0sCFOTAkBkZlXk
	 f5HsxNBuuVNDba/9Y6Y7DR13gyWh+Kwj/asiU/4WG+B7hCChbd3KJ6+2w8OVyhq4yWbZX
	 FviwYsCTSorI0qo6R9FKXUDhFQkffKwLXoNQXqSO9P3+3UiOC6mvV4daztUOTQpbTLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
	b=s/krCxEj+ESSt84vnurkHU2aF5/yTtqfItfqgx+uHncGiR4nISfkZL6JQ2Zm6CyHYnAC
	 ImepwaPxIo8OWbWT9ZAAY8RPfk6M28doGFD5TkGQrziJvw9g2dIHacfEPP7PX1+yG2aJj
	 4qqRK1jIvK528cHaixA/PKN7sKYl21KimEMwZPnLTKVppqAZaprIyQkr51JRMDvZzcgdS
	 HIrZrGR6pgjigKqKlYqRFlyGuK6rmO9Pt/gPRmfu/HhR90wX4PODQshdf7TlaU3BqfJTH
	 BIG1ebG+yJPYruromwSjoXuTxDAMBC1av6GX72FYcVPFm/vLfEcMT7s3iCNPu7jmpiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPzDoaK6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB6E606A31C
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 11:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB6E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPzDoaK6
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b3402105b9so70731917b3.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 03:18:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037536; cv=none;
        d=google.com; s=arc-20260327;
        b=RuUhz3YZVfJqSXOgf7W8kttvrthwzmMa7n+TPDkSfnRb5qL+TwX+QZakWcgApSZPEn
         eiFj4ScuJw/YCwQHutTe0TJ05A/nr2iCi+azPpzbApgphjJZageI6/Rblrl9gEhq2KCN
         yfNEyGCAnyGYerEKvus2TWmjNdErYZCtGR+BEiFkb/NqN4ISwwjzIeUVQwJDFTmOEoQp
         ZZqPk5MocpsLUyeNoq1IgFCLegmvV42McNHLq3GfJIvMn79aRphellF6Gmo/1I98ErIo
         J8I1uouoXsjbbOfYToOSh+VBGSqMrEgIv9OYIQ2yE+xeEFWRIPYIUXNQD/0UIHob7Y5M
         T9vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
        fh=Q0oF31E/YPobF/mPqZvtlY5WjOnkaxHXZ/+6jXXkgZU=;
        b=lktmk5we7Ybweru+mhw5jsrarXyf8DTaCsH5DMiNJcsKQM2YS4lrIDK9l5r+MubJEy
         5u0vyIdoKd9yePNCBC/jpwqMmSo1miUWPRA2wSppHU1jVGby0ZeL6eLekEleBbCTsDCB
         3x7FdjJ3rFpmRekjGJUGtJhu89p0GMK9et079xnxPkKwqjBD/OvHwVkUHsdBWkHz6cVa
         P/Fi2a+P44emflhS6EXn1KmBr5V5LBT0C5zEWqMyoQPTHAmKGElGpQIgucFxD7UAwRV5
         k45nHZPSkJL9bV+nuUcJtsKuYdnvIX/sDjZGxcoFe9lgZ1M78QltSV57E98czHCuk5wb
         qKjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037536; x=1796642336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
        b=SPzDoaK6gue0yM11B1bUyT3XpiMldBdNBDhWuW8g8WUc6aUobxENXDTCTvcIkttJcU
         a2wPbcg16bgQTEI/nbeYEjAAE9eipeyXHWUP4pN6XY7wxzDUgr9PB7wzvmzvzRg3BBvH
         ntruOGHOUEiEeU2vr+CsL7yZzYzke7MJ+emjdCo0ZTfD4K/1w+6rg1z48QKY6v+FyKUx
         s6oKCvX45zTYgLg3/BE+5i3wWJNis5iabmQRmuuNzgOryxybW2OyQ2YV6hOkIa5482gk
         YCXH5GcSNiFAszqFE5iPTVFAdsnRwM/4+xQGz+Psq2vOptDk3u0LGcKOiKIW1hIqBObj
         g6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037536; x=1796642336;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEkeOs01JZB29kELP87V9GwBU6VeLZaZmwFbjDtOjmY=;
        b=KT7Mt/BKsXH2Q6SdmlkP3sScIxOw4EtSo8/kPUvjAY/l92AcnTaqaFf4kJMYEUtqLU
         GxaTJ3YIy0kjT9BivqgO4dt4ixCwQZjPTCGpEBYep1f2huhbAtgNXpC4xnpqaa7AeYW+
         zofUiswg6SLDau65TRgRIWBjRG57NYQ95d8wdPquN3/fz7g89kLdVmEJY/dICWFM4lLq
         jHpGD0CNaUAqfTWglpAXzAyW+PiCHq0zd09+15tPctmKwb1UiQcSjugJOr6lfvLQ8GEs
         OaxYOzHjfmlmBXiq90AVVR4emD2/Z5o3eanYdxp4zRtA03RuVk7Fv+TYr9Yh/XNJtgvO
         qV3Q==
X-Forwarded-Encrypted: i=1; AL+hErFDNHp7VgGwlGGNrC+HB9cVs5umwykb6Tm5A5whLh4KeYoD5y6ZpLF1Qvd466rCB/b3pQE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RGbV9oOney2axk1DggVFz5SwXcceWygi5Tj1Tm6VxJfmhcfx/
	JIquRrlwZO7+GDlThyRheuHcS3ybIiixYrOtKMtHmGVDgn5aspH1aOVO5C7SBw2qRaAsX8UhSm+
	QuTJdOb4yjcVjg3ETx+9tkvxX1uLPf9Y=
X-Gm-Gg: AZFdTZcs69yv8EC/VIK4VpblmmfyTftcJ4eOpSozXlvs5VgIqdZpremnvg/pmQHo2mS
	JdFiimnZCH/oUBZDilCgA76fpHK9MtO/nBhhp9Gw13/nn1OBTS+BBvs/a0gIUdGTSAmSKxps8ok
	IdXj6kVr//g4tWYRUzp9f82N6r9INAigViHSiY9V3CpMggoAZm7gOXlVzeLlE2x0pM8ZujrWyaF
	aDlWhR8dWswK9oDijAdt6aJMeUXoGDAG+C9Q7W3/ZIQyO0r9BGyZ7z+TaUT9qt/legraskZ3chi
	KIyASQREllTCmX/UzKv3uAe/nKhdx3HrH8d5+HBHaXFOEn6B7sckxiWUpuprxTPwGDoAvOQmrWQ
	WbemkZum08ubkyjA8d6W5dMwVgDTy4HRWIFY3WuOotBO6PEDb9kezGS4UWBt/qlHLZiE=
X-Received: by 2002:a05:690c:370a:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b52032cae7mr111479037b3.1.1796037536318; Mon, 30 Nov 2026
 03:18:56 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn> <e5b4867a457e5e2adaf17ea82781b13fce5d3489.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <e5b4867a457e5e2adaf17ea82781b13fce5d3489.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 19:18:45 +0800
X-Gm-Features: Aa3M54pU-JzQMRZWqJnaB-3T8QgG8m3jqibEdYowcdJQZsGUmTUxdxhHJpQBIMo
Message-ID: <CAEUhbmWfearOFhrBp5EG6bkccmx-tqXoTgjZ5GLJGB7opw_nUA@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] hw/char/dw8250: implement the UART status register
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
	kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
	Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
	=?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
	Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> The Rock 5B machine runs a vendor U-Boot and Linux that read the UART
> status register to check the transmitter and FIFO state. Implement the
> register.

Worth mentioning the reason why moving some macros from serial.c to serial.=
h

>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c         | 35 +++++++++++++++++++++++++++++++++++
>  hw/char/serial.c         | 21 ---------------------
>  include/hw/char/serial.h | 25 +++++++++++++++++++++++++
>  3 files changed, 60 insertions(+), 21 deletions(-)
>
> diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
> index 50baeae62c..80ace7f7a7 100644
> --- a/hw/char/dw8250.c
> +++ b/hw/char/dw8250.c
> @@ -6,6 +6,7 @@
>   */
>
>  #include "qemu/osdep.h"
> +#include "qemu/bitops.h"
>  #include "qemu/log.h"
>  #include "qapi/error.h"
>  #include "hw/char/dw8250.h"
> @@ -14,20 +15,54 @@
>
>  #define DW_UART_REGION_SIZE 0x100
>
> +#define DW_UART_USR   (0x7C >> 2) /* UART Status Register */
>  #define DW_UART_RE_EN (0xB4 >> 2) /* Receiver Output Enable Register */
>  #define DW_UART_DLF   (0xC0 >> 2) /* Divisor Latch Fraction Register */
>  #define DW_UART_CPR   (0xF4 >> 2) /* Component Parameter Register */
>  #define DW_UART_UCV   (0xF8 >> 2) /* UART Component Version */
>  #define DW_UART_CTR   (0xFC >> 2) /* Component Type Register */
>
> +/* UART Status Register bits */
> +#define DW_UART_USR_BUSY BIT(0) /* UART busy */
> +#define DW_UART_USR_TFNF BIT(1) /* Transmit FIFO not full */
> +#define DW_UART_USR_TFE  BIT(2) /* Transmit FIFO empty */
> +#define DW_UART_USR_RFNE BIT(3) /* Receive FIFO not empty */
> +#define DW_UART_USR_RFF  BIT(4) /* Receive FIFO full */
> +
>  #define DW_UART_UCV_VALUE 0x3332332A /* "323*" -> v3.23a */
>  #define DW_UART_CTR_VALUE 0x44570110 /* "DW" */
>
>  static uint64_t dw8250_ext_read(void *opaque, hwaddr addr, unsigned int =
size)
>  {
>      DW8250State *s =3D opaque;
> +    SerialState *serial =3D &s->serial_mm.serial;
>
>      switch (addr >> s->regshift) {
> +    case DW_UART_USR: {
> +        bool fifo_enabled =3D serial->fcr & UART_FCR_FE;
> +        bool thr_empty =3D serial->lsr & UART_LSR_THRE;
> +        bool tx_idle =3D serial->lsr & UART_LSR_TEMT;
> +        bool rx_ready =3D serial->lsr & UART_LSR_DR;
> +        bool tx_empty;
> +        bool tx_full;
> +        bool rx_full;
> +
> +        if (fifo_enabled) {
> +            tx_empty =3D fifo8_is_empty(&serial->xmit_fifo);
> +            tx_full =3D fifo8_is_full(&serial->xmit_fifo);
> +            rx_full =3D fifo8_is_full(&serial->recv_fifo);
> +        } else {
> +            tx_empty =3D thr_empty;
> +            tx_full =3D !thr_empty;
> +            rx_full =3D rx_ready;
> +        }
> +
> +        return (!tx_idle ? DW_UART_USR_BUSY : 0) |
> +               (!tx_full ? DW_UART_USR_TFNF : 0) |
> +               (tx_empty ? DW_UART_USR_TFE : 0) |
> +               (rx_ready ? DW_UART_USR_RFNE : 0) |
> +               (rx_full ? DW_UART_USR_RFF : 0);
> +    }
>      case DW_UART_UCV:
>          return DW_UART_UCV_VALUE;
>      case DW_UART_CPR:
> diff --git a/hw/char/serial.c b/hw/char/serial.c
> index fefd2cf9fc..0a9821945c 100644
> --- a/hw/char/serial.c
> +++ b/hw/char/serial.c
> @@ -84,27 +84,6 @@
>  #define UART_MSR_DCTS       0x01    /* Delta CTS */
>  #define UART_MSR_ANY_DELTA  0x0F    /* Any of the delta bits! */
>
> -#define UART_LSR_TEMT       0x40    /* Transmitter empty */
> -#define UART_LSR_THRE       0x20    /* Transmit-hold-register empty */
> -#define UART_LSR_BI         0x10    /* Break interrupt indicator */
> -#define UART_LSR_FE         0x08    /* Frame error indicator */
> -#define UART_LSR_PE         0x04    /* Parity error indicator */
> -#define UART_LSR_OE         0x02    /* Overrun error indicator */
> -#define UART_LSR_DR         0x01    /* Receiver data ready */
> -#define UART_LSR_INT_ANY    0x1E    /* Any of the lsr-interrupt-triggeri=
ng status bits */
> -
> -/* Interrupt trigger levels. The byte-counts are for 16550A - in newer U=
ARTs the byte-count for each ITL is higher. */
> -
> -#define UART_FCR_ITL_1      0x00 /* 1 byte ITL */
> -#define UART_FCR_ITL_2      0x40 /* 4 bytes ITL */
> -#define UART_FCR_ITL_3      0x80 /* 8 bytes ITL */
> -#define UART_FCR_ITL_4      0xC0 /* 14 bytes ITL */
> -
> -#define UART_FCR_DMS        0x08    /* DMA Mode Select */
> -#define UART_FCR_XFR        0x04    /* XMIT Fifo Reset */
> -#define UART_FCR_RFR        0x02    /* RCVR Fifo Reset */
> -#define UART_FCR_FE         0x01    /* FIFO Enable */
> -
>  #define MAX_XMIT_RETRY      4
>
>  static void serial_receive1(void *opaque, const uint8_t *buf, int size);
> diff --git a/include/hw/char/serial.h b/include/hw/char/serial.h
> index ea82ffac47..6bb6dad980 100644
> --- a/include/hw/char/serial.h
> +++ b/include/hw/char/serial.h
> @@ -34,6 +34,31 @@
>
>  #define UART_FIFO_LENGTH    16      /* 16550A Fifo Length */
>
> +#define UART_LSR_TEMT       0x40    /* Transmitter empty */
> +#define UART_LSR_THRE       0x20    /* Transmit-hold-register empty */
> +#define UART_LSR_BI         0x10    /* Break interrupt indicator */
> +#define UART_LSR_FE         0x08    /* Frame error indicator */
> +#define UART_LSR_PE         0x04    /* Parity error indicator */
> +#define UART_LSR_OE         0x02    /* Overrun error indicator */
> +#define UART_LSR_DR         0x01    /* Receiver data ready */
> +/* Any of the lsr-interrupt-triggering status bits */
> +#define UART_LSR_INT_ANY    0x1E
> +
> +/*
> + * Interrupt trigger levels. The byte-counts are for 16550A - in newer U=
ARTs
> + * the byte-count for each ITL is higher.
> + */
> +
> +#define UART_FCR_ITL_1      0x00 /* 1 byte ITL */
> +#define UART_FCR_ITL_2      0x40 /* 4 bytes ITL */
> +#define UART_FCR_ITL_3      0x80 /* 8 bytes ITL */
> +#define UART_FCR_ITL_4      0xC0 /* 14 bytes ITL */

nits: please make the /* */ block indentation aligned with other 2 blocks

> +
> +#define UART_FCR_DMS        0x08    /* DMA Mode Select */
> +#define UART_FCR_XFR        0x04    /* XMIT Fifo Reset */
> +#define UART_FCR_RFR        0x02    /* RCVR Fifo Reset */
> +#define UART_FCR_FE         0x01    /* FIFO Enable */
> +
>  struct SerialState {
>      DeviceState parent;
>
> --

With above fixed,
Reviewed-by: Bin Meng <bin.meng@processmission.com>

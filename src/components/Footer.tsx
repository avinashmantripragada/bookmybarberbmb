import { cn } from "@/lib/utils";

const Footer = ({ className }: { className?: string }) => {
  const year = new Date().getFullYear();

  return (
    <footer className={cn("w-full px-5 pt-10 pb-8 text-center", className)}>
      <p className="text-xs font-medium tracking-wide text-muted-foreground sm:text-sm">
        © {year} BookMyBarber. All Rights Reserved.
      </p>
      <p className="mt-1.5 text-[10px] font-light italic tracking-[0.22em] text-muted-foreground/55 sm:text-[11px]">
        by Avinash Mantripragada
      </p>
    </footer>
  );
};

export default Footer;
